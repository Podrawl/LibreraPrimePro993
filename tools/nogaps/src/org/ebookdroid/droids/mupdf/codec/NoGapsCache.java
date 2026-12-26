package org.ebookdroid.droids.mupdf.codec;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.util.Arrays;
import java.util.Comparator;
import java.util.zip.ZipFile;

/**
 * Keeps what makes reopening a book quick: the converted copy of the book and MuPDF's saved layout
 * (the "+accel" file). The app threw both away whenever another book was opened, or whenever it
 * was merely sent to the background while a book was loading. Plain java.io only.
 */
public final class NoGapsCache {
    private static final long BOOKS_MAX = 600L * 1024 * 1024;
    private static final long ACCEL_MAX = 200L * 1024 * 1024;

    private NoGapsCache() {
    }

    private static volatile long t0 = System.currentTimeMillis();

    /** A book starts opening: the times in /sdcard/Download/librera-tempo.txt count from here. */
    public static void t0() {
        t0 = System.currentTimeMillis();
        NoGaps.resetKey();
        mark("open-start");
    }

    // ---- fast opening: the page table of a book, saved, so a laid-out book is not needed to open it ----

    public static native int layoutOnly(long handle, int w, int h, int size);

    public static native int[] chapterCounts(long handle);

    public static native int lastActual();

    private static volatile File usedTable;

    public static native long openPageAt(long handle, int chapter, int pageInChapter, int expected);

    private static volatile String sig = "";
    private static volatile boolean libTried;
    private static volatile boolean libOk;
    private static volatile long fastHandle;
    private static volatile int[] cum;

    private static boolean lib() {
        if (!libTried) {
            libTried = true;
            try {
                System.loadLibrary("fasttest");
                libOk = true;
            } catch (Throwable e) {
                libOk = false;
            }
        }
        return libOk;
    }

    /** A book is about to be opened by MuPDF: what its saved page table has to match. */
    public static void doc(String fname, String css, int flag, float imageScale) {
        fastHandle = 0;
        cum = null;
        sig = "";
        try {
            if (fname != null && fname.toLowerCase().endsWith(".epub")) {
                final File f = new File(fname);
                sig = "v2|" + fname + "|" + f.lastModified() + "|" + f.length() + "|" + (css == null ? 0 : css.hashCode()) + "|" + flag + "|" + imageScale;
            }
        } catch (Throwable e) {
            sig = "";
        }
    }

    private static File tableFile(int w, int h, int size) {
        try {
            final File dir = accelDir();
            if (dir == null) {
                return null;
            }
            return new File(dir, "pages-" + Integer.toHexString((sig + "|" + w + "x" + h + "s" + size).hashCode()) + ".txt");
        } catch (Throwable e) {
            return null;
        }
    }

    private static volatile File accelFolder;

    private static File accelDir() {
        return accelFolder;
    }

    /** Stands in for the native getPageCount: with a saved table the book is only laid out as pages are asked for. */
    public static int nativeCount(long handle, int w, int h, int size) {
        try {
            if (sig.length() > 0 && lib()) {
                final File f = tableFile(w, h, size);
                if (f != null && f.isFile()) {
                    final BufferedReader r = new BufferedReader(new FileReader(f));
                    String sg;
                    String nums;
                    try {
                        sg = r.readLine();
                        nums = r.readLine();
                    } finally {
                        r.close();
                    }
                    if (sig.equals(sg) && nums != null && nums.length() > 0) {
                        final String[] parts = nums.split(",");
                        final int[] c = new int[parts.length];
                        for (int i = 0; i < c.length; i++) {
                            c[i] = Integer.parseInt(parts[i]);
                        }
                        if (layoutOnly(handle, w, h, size) != 1) {
                            throw new IllegalStateException("not the expected libMuPDF build");
                        }
                        fastHandle = handle;
                        usedTable = f;
                        cum = c;
                        mark("page table from disk, " + (c.length - 1) + " chapters, " + c[c.length - 1] + " pages");
                        return c[c.length - 1];
                    }
                }
            }
        } catch (Throwable e) {
            cum = null;
        }
        fastHandle = 0;
        cum = null;
        final int count = MuPdfDocument.getPageCount(handle, w, h, size);
        try {
            if (count > 0 && sig.length() > 0 && lib()) {
                final int[] counts = chapterCounts(handle);
                final File f = tableFile(w, h, size);
                if (counts != null && counts.length > 0 && f != null) {
                    final StringBuilder sb = new StringBuilder();
                    long total = 0;
                    for (int i = 0; i < counts.length; i++) {
                        sb.append(total).append(',');
                        total += counts[i];
                    }
                    sb.append(total);
                    if (total == count) {
                        final FileWriter wr = new FileWriter(f);
                        try {
                            wr.write(sig + "\n" + sb + "\n");
                        } finally {
                            wr.close();
                        }
                        mark("page table saved, " + counts.length + " chapters, " + total + " pages");
                    }
                }
            }
        } catch (Throwable e) {
        }
        return count;
    }

    /** Stands in for the native page open: with a table it goes straight to the chapter. */
    public static long openPage(long handle, int page) {
        final int[] t = cum;
        if (t != null && handle == fastHandle && page >= 1) {
            try {
                final int idx = page - 1;
                int lo = 0;
                int hi = t.length - 2;
                while (lo < hi) {
                    final int mid = (lo + hi + 1) >>> 1;
                    if (t[mid] <= idx) {
                        lo = mid;
                    } else {
                        hi = mid - 1;
                    }
                }
                if (idx < t[t.length - 1]) {
                    final long r = openPageAt(handle, lo, idx - t[lo], t[lo + 1] - t[lo]);
                    if (r > 0) {
                        return r;
                    }
                    if (r < 0) {
                        // the book no longer lays out the way the table says: forget it
                        cum = null;
                        mark("page table does not match the book (chapter " + lo + ": table says " + (t[lo + 1] - t[lo]) + " pages, MuPDF says " + lastActual() + "), dropped and deleted");
                        try {
                            final File bad = usedTable;
                            if (bad != null) {
                                bad.delete();
                            }
                        } catch (Throwable e) {
                        }
                    }
                }
            } catch (Throwable e) {
            }
        }
        return MuPdfPage.open(handle, page);
    }

    public static native String bench(String path, int w, int h, float em, String log);

    private static volatile boolean probing;

    /**
     * One-off measurement, run once on the first EPUB opened: how long MuPDF takes to lay out a single
     * chapter compared with the whole book. The result goes to /sdcard/Download/librera-fasttest.txt.
     */
    public static void probe(final String path) {
        try {
            if (path == null || probing || !path.toLowerCase().endsWith(".epub") || new File(path).length() < 1000000L) {
                return;
            }
            final File out = new File("/sdcard/Download/librera-fasttest.txt");
            if (out.exists() || !out.getParentFile().isDirectory()) {
                return;
            }
            probing = true;
            // a big stack: the HTML layout of a chapter recurses deeply, and an ordinary thread has 1 MB
            new Thread(null, new Runnable() {
                @Override public void run() {
                    try {
                        // let the app finish laying the book out first, so the numbers are not skewed
                        Thread.sleep(25000);
                        write(out, "started, if this stays the only line the test crashed\n" + path + "\n");
                        System.loadLibrary("fasttest");
                        write(out, bench(path, 1080, 2356, 24f, out.getPath()));
                    } catch (Throwable e) {
                        write(out, "failed: " + e);
                    }
                }
            }, "fasttest", 256L * 1024 * 1024).start();
        } catch (Throwable e) {
        }
    }

    private static void write(File f, String text) {
        try {
            final java.io.FileWriter w = new java.io.FileWriter(f, false);
            try {
                w.write(text);
            } finally {
                w.close();
            }
        } catch (Throwable e) {
        }
    }

    public static synchronized void mark(String what) {
        try {
            final File dir = new File("/sdcard/Download");
            if (!dir.isDirectory()) {
                return;
            }
            final java.io.FileWriter w = new java.io.FileWriter(new File(dir, "librera-tempo.txt"), true);
            try {
                w.write((System.currentTimeMillis() - t0) + " ms  " + what + "\n");
            } finally {
                w.close();
            }
        } catch (Throwable e) {
        }
    }

    /** Replaces CacheZipUtils.removeFiles(files, current): drops only the oldest copies over a size. */
    public static void keepRecent(File[] files, File current) {
        try {
            prune(files, BOOKS_MAX, current == null ? null : current.getName());
        } catch (Throwable e) {
        }
    }

    /** Replaces CacheZipUtils.removeFiles(files) on cancel: drops only converted copies cut short. */
    public static boolean keepComplete(File[] files) {
        try {
            if (files != null) {
                for (File f : files) {
                    if (f != null && f.isFile() && f.getName().endsWith(".epub") && !isZip(f)) {
                        f.delete();
                    }
                }
            }
        } catch (Throwable e) {
        }
        return true;
    }

    /** The saved layout moves from Temp, which gets emptied, to a folder beside it that does not. */
    public static String accel(String path) {
        try {
            final File f = new File(path);
            final File parent = f.getParentFile();
            final File root = parent == null ? null : parent.getParentFile();
            if (root == null) {
                return path;
            }
            final File dir = new File(root, "Accel");
            if (!dir.isDirectory()) {
                dir.mkdirs();
            }
            prune(dir.listFiles(), ACCEL_MAX, f.getName());
            accelFolder = dir;
            final File out = new File(dir, f.getName());
            mark("mupdf-open-start, saved layout " + (out.isFile() ? out.length() + " bytes" : "missing"));
            return out.getPath();
        } catch (Throwable e) {
            return path;
        }
    }

    private static boolean isZip(File f) {
        ZipFile z = null;
        try {
            z = new ZipFile(f);
            return z.size() > 0;
        } catch (Throwable e) {
            return false;
        } finally {
            try {
                if (z != null) {
                    z.close();
                }
            } catch (Throwable e) {
            }
        }
    }

    private static void prune(File[] files, long max, String keep) {
        if (files == null) {
            return;
        }
        Arrays.sort(files, new Comparator<File>() {
            @Override public int compare(File a, File b) {
                return Long.compare(b.lastModified(), a.lastModified());
            }
        });
        long total = 0;
        for (File f : files) {
            if (f == null || !f.isFile() || f.getName().equals("outline")) {
                continue;
            }
            total += f.length();
            if (total > max && (keep == null || !f.getName().startsWith(keep))) {
                f.delete();
            }
        }
    }
}
