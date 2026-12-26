package org.ebookdroid.droids.mupdf.codec;

import java.io.File;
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
