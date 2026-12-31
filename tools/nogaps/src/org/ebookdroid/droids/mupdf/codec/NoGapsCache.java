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

    // ---- fast opening: see nativeCount ----

    private static volatile String sig = "";

    /** A book is about to be opened by MuPDF: what its saved layout and learned height belong to. */
    public static void doc(String fname, String css, int flag, float imageScale) {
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

    private static volatile File accelFolder;

    private static File accelDir() {
        return accelFolder;
    }

    private static volatile int countCalls;
    private static volatile int firstW;
    private static volatile int firstH;

    private static File heightMap() {
        final File dir = accelDir();
        return dir == null ? null : new File(dir, "heights.txt");
    }

    /** The height the book ends up laid out with when the first layout asks for h, learned from earlier openings (any book, any font). */
    private static int learnedHeight(int w, int h) {
        try {
            final File f = heightMap();
            if (f != null && f.isFile()) {
                final String key = NoGaps.orientation() + " " + w + " " + h + " ";
                final BufferedReader r = new BufferedReader(new FileReader(f));
                try {
                    String line;
                    while ((line = r.readLine()) != null) {
                        if (line.startsWith(key)) {
                            return Integer.parseInt(line.substring(key.length()).trim());
                        }
                    }
                } finally {
                    r.close();
                }
            }
        } catch (Throwable e) {
        }
        return h;
    }

    private static void learnHeight(int w, int asked, int ended) {
        try {
            final File f = heightMap();
            if (f == null) {
                return;
            }
            final String key = NoGaps.orientation() + " " + w + " " + asked + " ";
            final StringBuilder sb = new StringBuilder();
            if (f.isFile()) {
                final BufferedReader r = new BufferedReader(new FileReader(f));
                try {
                    String line;
                    while ((line = r.readLine()) != null) {
                        if (!line.startsWith(key) && sb.length() < 4000) {
                            sb.append(line).append('\n');
                        }
                    }
                } finally {
                    r.close();
                }
            }
            sb.append(key).append(ended).append('\n');
            final FileWriter wr = new FileWriter(f);
            try {
                wr.write(sb.toString());
            } finally {
                wr.close();
            }
        } catch (Throwable e) {
        }
    }

    /**
     * MuPDF keeps, in the saved layout (the "+accel" file), how many pages each chapter has, but for ONE layout only:
     * if the book is laid out the same way as the saved one, counting its pages reads those numbers and parses nothing.
     * The app lays a book out twice as it opens, first with one view height and then with another, so the saved layout
     * (made by the second) never matched the first and the whole book was parsed on every opening, ~5 s. The first
     * layout now uses the height the openings before it ended with, so it matches. That also keeps the page count of the
     * first layout (which names the saved page sizes) the same from one opening to the next.
     */
    public static int nativeCount(long handle, int w, int h, int size) {
        final long t = System.currentTimeMillis();
        int useH = h;
        final int call = ++countCalls;
        if (call == 1) {
            firstW = w;
            firstH = h;
            useH = learnedHeight(w, h);
        } else if (call == 2 && w == firstW && h != firstH) {
            learnHeight(w, firstH, h);
        }
        final int count = MuPdfDocument.getPageCount(handle, w, useH, size);
        mark("page count " + count + " for height " + useH + (useH != h ? " (asked " + h + ")" : "") + ", took " + (System.currentTimeMillis() - t) + " ms");
        return count;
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

    /**
     * Cache that must survive: a folder "Cache" inside the Librera folder on shared storage, outside the app's cache folder (which the system, some ROMs
     * and backup apps empty or skip). Anything that rebuilds itself.
     */
    private static File base() {
        File root = null;
        try {
            root = (File) Class.forName("com.foobnix.model.AppProfile").getField("SYNC_FOLDER_ROOT").get(null);
        } catch (Throwable e) {
        }
        if (root == null) {
            try {
                root = new File(android.os.Environment.getExternalStorageDirectory(), "Librera");
            } catch (Throwable e) {
                root = new File("/sdcard/Librera");
            }
        }
        return new File(root, "Cache");
    }

    private static volatile boolean pagesPruned;

    /** Where the cropped page sizes of a book are kept (was the app's Recent cache folder). */
    public static File pagesDir(File original) {
        try {
            final File dir = new File(base(), "Pages");
            if (!dir.isDirectory() && !dir.mkdirs()) {
                return original;
            }
            if (!pagesPruned) {
                pagesPruned = true;
                prune(dir.listFiles(), 100L * 1024 * 1024, "");
            }
            return dir;
        } catch (Throwable e) {
            return original;
        }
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
            File dir = new File(base(), "Accel");
            if (!dir.isDirectory() && !dir.mkdirs()) {
                dir = new File(root, "Accel");
                if (!dir.isDirectory()) {
                    dir.mkdirs();
                }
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
