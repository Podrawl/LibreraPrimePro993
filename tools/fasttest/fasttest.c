// Benchmark: how long does MuPDF take to lay out ONE chapter of an EPUB compared with the whole book?
// Opens its own context/document through the symbols libMuPDF.so already exports.
#include <jni.h>
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <time.h>
#include <signal.h>
#include <unistd.h>
#include <fcntl.h>
#include <unwind.h>
#include <dlfcn.h>
#include <mupdf/fitz.h>

static double now_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000.0 + ts.tv_nsec / 1e6;
}

static int logfd = -1;
static volatile const char *step = "start";

struct bt { int depth; };

static _Unwind_Reason_Code unwind_cb(struct _Unwind_Context *uc, void *arg) {
    struct bt *b = (struct bt *) arg;
    uintptr_t pc = _Unwind_GetIP(uc);
    if (pc && b->depth < 14) {
        Dl_info info;
        char m[300];
        int k;
        if (dladdr((void *) pc, &info) && info.dli_fname) {
            k = snprintf(m, sizeof(m), "  #%d pc %p %s+0x%lx (%s)\n", b->depth, (void *) pc,
                         info.dli_sname ? info.dli_sname : "?", info.dli_saddr ? (long) (pc - (uintptr_t) info.dli_saddr) : 0L,
                         strrchr(info.dli_fname, '/') ? strrchr(info.dli_fname, '/') + 1 : info.dli_fname);
        } else {
            k = snprintf(m, sizeof(m), "  #%d pc %p\n", b->depth, (void *) pc);
        }
        if (logfd >= 0) write(logfd, m, k);
        b->depth++;
    }
    return b->depth >= 14 ? _URC_END_OF_STACK : _URC_NO_REASON;
}

static void on_signal(int sig, siginfo_t *si, void *uctx) {
    char m[200];
    int k = snprintf(m, sizeof(m), "CRASH signal %d fault address %p during: %s\n", sig, si ? si->si_addr : NULL, (const char *) step);
    if (logfd >= 0) write(logfd, m, k);
    struct bt b = { 0 };
    _Unwind_Backtrace(unwind_cb, &b);
    signal(sig, SIG_DFL);
    raise(sig);
}

static void install_handlers(void) {
    static char altstack[1 << 16];
    stack_t ss;
    ss.ss_sp = altstack;
    ss.ss_size = sizeof(altstack);
    ss.ss_flags = 0;
    sigaltstack(&ss, NULL);
    struct sigaction sa;
    memset(&sa, 0, sizeof(sa));
    sa.sa_sigaction = on_signal;
    sa.sa_flags = SA_SIGINFO | SA_ONSTACK;
    sigaction(SIGSEGV, &sa, NULL);
    sigaction(SIGABRT, &sa, NULL);
    sigaction(SIGBUS, &sa, NULL);
}

// every line goes to the buffer (returned at the end) and straight to the file, so a crash still leaves the trail
#define LOGF(...) do { int before = n; n += snprintf(buf + n, sizeof(buf) - n, __VA_ARGS__); \
    if (logfd >= 0) write(logfd, buf + before, n - before); } while (0)
#define STEP(name) do { step = name; if (logfd >= 0) { write(logfd, "-> ", 3); write(logfd, name, strlen(name)); write(logfd, "\n", 1); } } while (0)

JNIEXPORT jstring JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_bench(JNIEnv *env, jclass cls, jstring jpath, jint w, jint h, jfloat em, jstring jlog) {
    static char buf[8192];
    int n = 0;
    const char *logpath = (*env)->GetStringUTFChars(env, jlog, NULL);
    logfd = open(logpath, O_WRONLY | O_APPEND | O_CREAT, 0644);
    (*env)->ReleaseStringUTFChars(env, jlog, logpath);
    install_handlers();
    const char *path = (*env)->GetStringUTFChars(env, jpath, NULL);
    STEP("new context");
    fz_context *ctx = fz_new_context(NULL, NULL, 64 << 20);
    if (!ctx) {
        (*env)->ReleaseStringUTFChars(env, jpath, path);
        return (*env)->NewStringUTF(env, "fz_new_context failed (version mismatch?)");
    }
    fz_document *doc = NULL;
    fz_page *page = NULL;
    fz_pixmap *pix = NULL;
    fz_device *dev = NULL;
    double t;
    LOGF("file: %s\nlayout %dx%d em=%.1f\n", path, (int) w, (int) h, (double) em);
    fz_try(ctx) {
        STEP("register handlers");
        fz_register_document_handlers(ctx);
        t = now_ms();
        // the Librera build parses a user stylesheet while reading a chapter; a context without one crashed in fz_parse_css
        STEP("set user css");
        fz_set_user_css(ctx, "p { margin: 0; }");
        fz_set_use_document_css(ctx, 1);
        STEP("open document");
        doc = fz_open_document(ctx, path);
        LOGF("open: %.0f ms\n", now_ms() - t);
        t = now_ms();
        STEP("layout");
        fz_layout_document(ctx, doc, (float) w, (float) h, em);
        LOGF("fz_layout_document: %.0f ms\n", now_ms() - t);
        t = now_ms();
        STEP("count chapters");
        int nch = fz_count_chapters(ctx, doc);
        LOGF("fz_count_chapters: %d chapters, %.0f ms\n", nch, now_ms() - t);
        int order[3] = { nch / 2, nch - 1, 0 };
        for (int i = 0; i < 3; i++) {
            t = now_ms();
            STEP("count pages of one chapter");
            int np = fz_count_chapter_pages(ctx, doc, order[i]);
            LOGF("chapter %d alone (cold): %d pages, %.0f ms\n", order[i], np, now_ms() - t);
        }
        // load + render the first page of the middle chapter
        t = now_ms();
        STEP("load chapter page");
        page = fz_load_chapter_page(ctx, doc, nch / 2, 0);
        double t_load = now_ms() - t;
        fz_rect r = fz_bound_page(ctx, page);
        fz_irect bbox = fz_round_rect(r);
        pix = fz_new_pixmap_with_bbox(ctx, fz_device_rgb(ctx), bbox, NULL, 1);
        fz_clear_pixmap_with_value(ctx, pix, 255);
        fz_matrix m = { 1, 0, 0, 1, 0, 0 };
        dev = fz_new_draw_device(ctx, m, pix);
        STEP("render page");
        fz_run_page(ctx, page, dev, m, NULL);
        fz_close_device(ctx, dev);
        LOGF("load page of middle chapter: %.0f ms; load+render: %.0f ms\n", t_load, now_ms() - t);
        // everything else, one chapter at a time
        t = now_ms();
        long total = 0;
        for (int c = 0; c < nch; c++) {
            STEP("count all chapters");
            total += fz_count_chapter_pages(ctx, doc, c);
        }
        LOGF("remaining chapters (all): %.0f ms, %ld pages in total\n", now_ms() - t, total);
    }
    fz_always(ctx) {
        fz_drop_device(ctx, dev);
        fz_drop_pixmap(ctx, pix);
        fz_drop_page(ctx, page);
        fz_drop_document(ctx, doc);
    }
    fz_catch(ctx) {
        LOGF("ERROR: %s\n", fz_caught_message(ctx));
    }
    // reference: the way the app does it now (fresh document, count every page at once)
    fz_document *doc2 = NULL;
    fz_try(ctx) {
        STEP("reference: open");
        doc2 = fz_open_document(ctx, path);
        fz_layout_document(ctx, doc2, (float) w, (float) h, em);
        t = now_ms();
        STEP("reference: count pages");
        int pages = fz_count_pages(ctx, doc2);
        LOGF("REFERENCE fz_count_pages on a fresh document: %d pages, %.0f ms\n", pages, now_ms() - t);
    }
    fz_always(ctx) {
        fz_drop_document(ctx, doc2);
    }
    fz_catch(ctx) {
        LOGF("ERROR (reference): %s\n", fz_caught_message(ctx));
    }
    fz_drop_context(ctx);
    (*env)->ReleaseStringUTFChars(env, jpath, path);
    return (*env)->NewStringUTF(env, buf);
}

// ---------------------------------------------------------------------------------------------
// Fast opening. The handle Librera keeps per document is { fz_context *ctx; fz_document *doc; ...; char *accel at +0x18 },
// and a page handle is { ctx, fz_page *page, ?, fz_display_list *list } (read from MuPdfDocument_getPageCount and MuPdfPage_open).
// ---------------------------------------------------------------------------------------------
#define CTX(h) (((fz_context **) (h))[0])
#define DOC(h) (((fz_document **) (h))[1])

// Librera's getPageCount stores the font size in a global of libMuPDF before it lays the book out
// (`str w23, [x8, #0x620]` with x8 = page 0x148f000 in the 9.4.8 build), and the layout reads it. Without that store the
// layout comes out different from the one the saved table was made with. The address is only valid for that exact build,
// so it is checked against where the JNI function sits (0xf11db0 in the same build).
#define GETPAGECOUNT_SYM "Java_org_ebookdroid_droids_mupdf_codec_MuPdfDocument_getPageCount"
#define GETPAGECOUNT_OFF 0xf11db0UL
#define FONTSIZE_GLOBAL_OFF 0x148f620UL

static int *font_size_global(void) {
    static int *cached = NULL;
    static int tried = 0;
    if (tried) return cached;
    tried = 1;
    void *lib = dlopen("libMuPDF.so", RTLD_NOW | RTLD_NOLOAD);
    if (!lib) return NULL;
    void *fn = dlsym(lib, GETPAGECOUNT_SYM);
    Dl_info info;
    if (!fn || !dladdr(fn, &info) || !info.dli_fbase) return NULL;
    if ((unsigned long) ((char *) fn - (char *) info.dli_fbase) != GETPAGECOUNT_OFF) return NULL;
    cached = (int *) ((char *) info.dli_fbase + FONTSIZE_GLOBAL_OFF);
    return cached;
}

// what getPageCount does, without counting every page of the book. Returns 1 if done, 0 if this build is not the expected one.
JNIEXPORT jint JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_layoutOnly(JNIEnv *env, jclass cls, jlong h, jint w, jint hh, jint size) {
    fz_context *ctx = CTX(h);
    fz_document *doc = DOC(h);
    if (!ctx || !doc) return 0;
    int *g = font_size_global();
    if (!g) return 0;
    *g = size;
    fz_try(ctx) {
        fz_layout_document(ctx, doc, (float) w, (float) hh, (float) size);
    }
    fz_catch(ctx) {
        return 0;
    }
    return 1;
}

// pages of every chapter, once the book is laid out (instant then)
JNIEXPORT jintArray JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_chapterCounts(JNIEnv *env, jclass cls, jlong h) {
    fz_context *ctx = CTX(h);
    fz_document *doc = DOC(h);
    if (!ctx || !doc) return NULL;
    volatile int ok = 0;
    int nch = 0;
    int *counts = NULL;
    fz_try(ctx) {
        nch = fz_count_chapters(ctx, doc);
        if (nch > 0 && nch < 100000) {
            counts = (int *) malloc(sizeof(int) * nch);
            for (int c = 0; c < nch; c++) counts[c] = fz_count_chapter_pages(ctx, doc, c);
            ok = 1;
        }
    }
    fz_catch(ctx) {
        ok = 0;
    }
    jintArray out = NULL;
    if (ok && counts) {
        out = (*env)->NewIntArray(env, nch);
        if (out) (*env)->SetIntArrayRegion(env, out, 0, nch, counts);
    }
    free(counts);
    return out;
}

static volatile int g_actual = -1;

JNIEXPORT jint JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_lastActual(JNIEnv *env, jclass cls) {
    return g_actual;
}

// MuPdfPage.open, but straight to a chapter: no layout of the chapters before it.
// Returns the page handle, 0 if it failed, -1 if the saved table does not match the book any more.
JNIEXPORT jlong JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_openPageAt(JNIEnv *env, jclass cls, jlong h, jint chapter, jint pageInChapter, jint expected) {
    fz_context *ctx = CTX(h);
    fz_document *doc = DOC(h);
    if (!ctx || !doc) return 0;
    fz_page *volatile page = NULL;
    fz_display_list *volatile list = NULL;
    fz_device *volatile dev = NULL;
    volatile int ok = 0;
    volatile int mismatch = 0;
    fz_try(ctx) {
        int actual = fz_count_chapter_pages(ctx, doc, chapter);
        if (actual != expected) {
            g_actual = actual;
            mismatch = 1;
        } else {
            page = fz_load_chapter_page(ctx, doc, chapter, pageInChapter);
            fz_rect r = fz_bound_page(ctx, page);
            list = fz_new_display_list(ctx, r);
            dev = fz_new_list_device(ctx, list);
            fz_matrix m = { 1, 0, 0, 1, 0, 0 };
            fz_run_page(ctx, page, dev, m, NULL);
            fz_close_device(ctx, dev);
            ok = 1;
        }
    }
    fz_always(ctx) {
        fz_drop_device(ctx, dev);
    }
    fz_catch(ctx) {
        ok = 0;
    }
    if (!ok) {
        fz_drop_display_list(ctx, list);
        fz_drop_page(ctx, page);
        return mismatch ? -1 : 0;
    }
    void **st = (void **) fz_malloc_no_throw(ctx, 32);
    if (!st) {
        fz_drop_display_list(ctx, list);
        fz_drop_page(ctx, page);
        return 0;
    }
    st[0] = ctx;
    st[1] = page;
    st[2] = NULL;
    st[3] = list;
    return (jlong) st;
}
