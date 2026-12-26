// Benchmark: how long does MuPDF take to lay out ONE chapter of an EPUB compared with the whole book?
// Opens its own context/document through the symbols libMuPDF.so already exports.
#include <jni.h>
#include <stdio.h>
#include <string.h>
#include <time.h>
#include <mupdf/fitz.h>

static double now_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000.0 + ts.tv_nsec / 1e6;
}

#define LOGF(...) do { n += snprintf(buf + n, sizeof(buf) - n, __VA_ARGS__); } while (0)

JNIEXPORT jstring JNICALL
Java_org_ebookdroid_droids_mupdf_codec_NoGapsCache_bench(JNIEnv *env, jclass cls, jstring jpath, jint w, jint h, jfloat em) {
    static char buf[8192];
    int n = 0;
    const char *path = (*env)->GetStringUTFChars(env, jpath, NULL);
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
        fz_register_document_handlers(ctx);
        t = now_ms();
        doc = fz_open_document(ctx, path);
        LOGF("open: %.0f ms\n", now_ms() - t);
        t = now_ms();
        fz_layout_document(ctx, doc, (float) w, (float) h, em);
        LOGF("fz_layout_document: %.0f ms\n", now_ms() - t);
        t = now_ms();
        int nch = fz_count_chapters(ctx, doc);
        LOGF("fz_count_chapters: %d chapters, %.0f ms\n", nch, now_ms() - t);
        int order[3] = { nch / 2, nch - 1, 0 };
        for (int i = 0; i < 3; i++) {
            t = now_ms();
            int np = fz_count_chapter_pages(ctx, doc, order[i]);
            LOGF("chapter %d alone (cold): %d pages, %.0f ms\n", order[i], np, now_ms() - t);
        }
        // load + render the first page of the middle chapter
        t = now_ms();
        page = fz_load_chapter_page(ctx, doc, nch / 2, 0);
        double t_load = now_ms() - t;
        fz_rect r = fz_bound_page(ctx, page);
        fz_irect bbox = fz_round_rect(r);
        pix = fz_new_pixmap_with_bbox(ctx, fz_device_rgb(ctx), bbox, NULL, 1);
        fz_clear_pixmap_with_value(ctx, pix, 255);
        fz_matrix m = { 1, 0, 0, 1, 0, 0 };
        dev = fz_new_draw_device(ctx, m, pix);
        fz_run_page(ctx, page, dev, m, NULL);
        fz_close_device(ctx, dev);
        LOGF("load page of middle chapter: %.0f ms; load+render: %.0f ms\n", t_load, now_ms() - t);
        // everything else, one chapter at a time
        t = now_ms();
        long total = 0;
        for (int c = 0; c < nch; c++) {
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
        doc2 = fz_open_document(ctx, path);
        fz_layout_document(ctx, doc2, (float) w, (float) h, em);
        t = now_ms();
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
