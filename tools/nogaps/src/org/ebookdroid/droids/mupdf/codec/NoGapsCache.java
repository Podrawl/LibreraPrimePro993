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
        countCalls = 0;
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

    private static volatile int countCalls;

    private static File heightFile(int w, int size) {
        try {
            final File dir = accelDir();
            if (dir == null || sig.length() == 0) {
                return null;
            }
            return new File(dir, "h-" + Integer.toHexString((sig + "|" + NoGaps.orientation() + "|" + w + "|" + size).hashCode()) + ".txt");
        } catch (Throwable e) {
            return null;
        }
    }

    /**
     * MuPDF keeps, in the saved layout (the "+accel" file), how many pages each chapter has, but for ONE layout only:
     * if the book is laid out the same way as the saved one, counting its pages reads those numbers and parses nothing.
     * The app lays a book out twice as it opens, first with one view height and then with another, so the saved layout
     * (made by the second) never matched the first and the whole book was parsed on every opening, ~5 s. The first
     * layout now uses the height the last opening ended with, so it matches.
     */
    public static int nativeCount(long handle, int w, int h, int size) {
        final long t = System.currentTimeMillis();
        int useH = h;
        final boolean first = ++countCalls == 1;
        final File hf = heightFile(w, size);
        try {
            if (first && hf != null && hf.isFile()) {
                final BufferedReader r = new BufferedReader(new FileReader(hf));
                try {
                    final int saved = Integer.parseInt(r.readLine().trim());
                    if (saved > 0) {
                        useH = saved;
                    }
                } finally {
                    r.close();
                }
            }
        } catch (Throwable e) {
            useH = h;
        }
        final int count = MuPdfDocument.getPageCount(handle, w, useH, size);
        try {
            if (hf != null && count > 0) {
                final FileWriter wr = new FileWriter(hf);
                try {
                    wr.write(String.valueOf(useH));
                } finally {
                    wr.close();
                }
            }
        } catch (Throwable e) {
        }
        mark("page count " + count + " for height " + useH + (useH != h ? " (asked " + h + ")" : "") + ", took " + (System.currentTimeMillis() - t) + " ms");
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
            final File out = new File(dir, f.getName() + "-o" + NoGaps.orientation());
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
