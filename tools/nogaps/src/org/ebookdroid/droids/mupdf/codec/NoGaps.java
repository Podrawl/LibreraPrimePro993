package org.ebookdroid.droids.mupdf.codec;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.Toast;
import android.graphics.RectF;
import com.foobnix.android.utils.Dips;
import com.foobnix.pdf.info.ExtUtils;
import com.foobnix.pdf.info.model.BookCSS;
import com.foobnix.pdf.info.wrapper.MagicHelper;
import java.io.*;
import java.util.HashMap;
import java.util.Map;
import org.ebookdroid.common.cache.PageCacheFile;
import org.ebookdroid.core.codec.CodecPageInfo;

/** Continuous reading: in scroll mode, text pages are cropped to their content and stacked with no gap. */
public final class NoGaps {
    private static final int HEIGHT_FACTOR = 1;
    public static volatile boolean enabled;
    private static volatile boolean pref = true;
    private static volatile int join = 0;

    /** Folded into the app's settings hash so that changing the option asks to apply and reload the book. */
    public static int mix(int h) {
        return (h * 31 + (pref ? 1 : 0)) * 31 + join;
    }
    private static final HashMap<Long, float[]> CROPS = new HashMap<Long, float[]>();

    private NoGaps() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences("continuous_reading", Context.MODE_PRIVATE);
    }

    private static volatile Object owner;

    /** Called when a scroll-mode reader closes; ignored if a newer reader already took over. */
    public static void leave(Object activity) {
        if (owner == null || owner == activity) {
            leave();
        }
    }

    private static volatile File cacheDir;
    private static String curDoc;
    private static boolean dirty;
    private static int added;

    private static File cacheFile(String doc) {
        File d = cacheDir;
        if (d == null) {
            return null;
        }
        long h = 1125899906842597L;
        for (int i = 0; i < doc.length(); i++) {
            h = 31 * h + doc.charAt(i);
        }
        return new File(new File(d, "nogaps"), Long.toHexString(h) + ".crops");
    }

    private static String memoPath, memoKey;
    private static long memoAt;

    private static synchronized String docKey(String path) {
        long now = System.currentTimeMillis();
        if (path != null && path.equals(memoPath) && now - memoAt < 3000) {
            return memoKey;
        }
        String k = docKey0(path);
        memoPath = path;
        memoKey = k;
        memoAt = now;
        return k;
    }

    private static String docKey0(String path) {
        long len = 0, mod = 0;
        try {
            File f = new File(path);
            len = f.length();
            mod = f.lastModified();
        } catch (Throwable e) {
        }
        int app = 0;
        try {
            app = ((Integer) Class.forName("com.foobnix.android.utils.Objects").getMethod("appHash").invoke(null))
                    .intValue();
        } catch (Throwable e) {
            try {
                app = BookCSS.get().fontSizeSp;
            } catch (Throwable e2) {
            }
        }
        return path + "|" + len + "|" + mod + "|" + app;
    }

    /** CROPS lock held by caller. */
    private static void loadLocked(String doc) {
        CROPS.clear();
        dirty = false;
        added = 0;
        File f = cacheFile(doc);
        if (f == null || !f.exists()) {
            return;
        }
        try {
            DataInputStream in = new DataInputStream(new BufferedInputStream(new FileInputStream(f), 1 << 16));
            try {
                int n = in.readInt();
                for (int i = 0; i < n; i++) {
                    long k = in.readLong();
                    int l = in.readByte();
                    CROPS.put(k, l == 2 ? new float[]{in.readFloat(), in.readFloat()} : new float[0]);
                }
            } finally {
                in.close();
            }
        } catch (Throwable e) {
            CROPS.clear();
        }
    }

    /** CROPS lock held by caller. */
    private static void saveLocked() {
        File f = curDoc == null || !dirty ? null : cacheFile(curDoc);
        if (f == null) {
            return;
        }
        try {
            f.getParentFile().mkdirs();
            File t = new File(f.getPath() + ".tmp");
            DataOutputStream out = new DataOutputStream(new BufferedOutputStream(new FileOutputStream(t), 1 << 16));
            try {
                out.writeInt(CROPS.size());
                for (Map.Entry<Long, float[]> e : CROPS.entrySet()) {
                    out.writeLong(e.getKey());
                    out.writeByte(e.getValue().length);
                    for (float v : e.getValue()) {
                        out.writeFloat(v);
                    }
                }
            } finally {
                out.close();
            }
            t.renameTo(f);
            dirty = false;
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    public static void enter(Context c) {
        owner = c;
        firstCrop = true;
        NoGapsCache.mark("viewer-created");
        try {
            cacheDir = c.getApplicationContext().getCacheDir();
        } catch (Throwable e) {
        }
        boolean on = true;
        try {
            on = prefs(c).getBoolean("on", true);
            join = Math.max(0, Math.min(16, prefs(c).getInt("join", 0)));
        } catch (Throwable e) {
            e.printStackTrace();
        }
        pref = on;
        enabled = on;
    }

    private static CheckBox firstCheckBox(View v) {
        if (v instanceof CheckBox && v.getVisibility() == View.VISIBLE) {
            return (CheckBox) v;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                CheckBox r = firstCheckBox(g.getChildAt(i));
                if (r != null) {
                    return r;
                }
            }
        }
        return null;
    }

    /** Adds the "continuous reading" checkbox to the advanced settings dialog. */
    public static void addOption(View root) {
        try {
            final CheckBox ref = firstCheckBox(root);
            if (ref == null || !(ref.getParent() instanceof ViewGroup)) {
                return;
            }
            final Context ctx = ref.getContext();
            View anchor = ref;
            ViewGroup parent = (ViewGroup) ref.getParent();
            while (parent != null && !(parent instanceof android.widget.LinearLayout
                    && ((android.widget.LinearLayout) parent).getOrientation() == android.widget.LinearLayout.VERTICAL)) {
                anchor = parent;
                parent = parent.getParent() instanceof ViewGroup ? (ViewGroup) parent.getParent() : null;
            }
            if (parent == null) {
                anchor = ref;
                parent = (ViewGroup) ref.getParent();
            }
            if (root.findViewWithTag("nogaps_option") != null) {
                return;
            }
            boolean pt = "pt".equals(java.util.Locale.getDefault().getLanguage());
            final CheckBox cb = new CheckBox(ctx);
            cb.setText(pt ? "Leitura contínua (sem espaço entre páginas, modo rolagem; reabra o livro)"
                    : "Continuous reading (no gap between pages, scroll mode; reopen the book)");
            cb.setTextColor(ref.getTextColors());
            cb.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, ref.getTextSize());
            cb.setTypeface(ref.getTypeface());
            cb.setPadding(ref.getPaddingLeft(), ref.getPaddingTop(), ref.getPaddingRight(), ref.getPaddingBottom());
            cb.setChecked(prefs(ctx).getBoolean("on", true));
            cb.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() {
                @Override
                public void onCheckedChanged(CompoundButton b, boolean checked) {
                    pref = checked;
                    prefs(ctx).edit().putBoolean("on", checked).apply();
                }
            });
            cb.setTag("nogaps_option");
            final android.widget.TextView label = new android.widget.TextView(ctx);
            label.setTextColor(ref.getTextColors());
            label.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, ref.getTextSize());
            label.setPadding(ref.getPaddingLeft() + ref.getPaddingRight(), ref.getPaddingTop(), ref.getPaddingRight(), 0);
            final String word = pt ? "Juntar páginas: " : "Join pages: ";
            int cur = Math.max(0, Math.min(16, prefs(ctx).getInt("join", 0)));
            label.setText(word + cur + " px");
            android.widget.SeekBar bar = new android.widget.SeekBar(ctx);
            bar.setMax(16);
            bar.setProgress(cur);
            bar.setOnSeekBarChangeListener(new android.widget.SeekBar.OnSeekBarChangeListener() {
                @Override
                public void onProgressChanged(android.widget.SeekBar b, int v, boolean user) {
                    join = v;
                    label.setText(word + v + " px");
                    prefs(ctx).edit().putInt("join", v).apply();
                }

                @Override
                public void onStartTrackingTouch(android.widget.SeekBar b) {
                }

                @Override
                public void onStopTrackingTouch(android.widget.SeekBar b) {
                }
            });
            parent.addView(bar, 0);
            parent.addView(label, 0);
            parent.addView(cb, 0);
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    public static void leave() {
        owner = null;
        enabled = false;
        clear();
    }

    public static void clear() {
        synchronized (CROPS) {
            saveLocked();
            CROPS.clear();
            curDoc = null;
        }
    }

    public static int height(int h, boolean epub) {
        return enabled && epub ? h * HEIGHT_FACTOR : h;
    }

    /** Unified (same size for all pages) layout is only valid when pages are not cropped. */
    public static boolean unified() {
        return !enabled;
    }

    public static float gap() {
        return (enabled ? 0f : 3f) - join;
    }

    private static volatile String layoutKey = "";

    /** Called as the page count is asked for: what the saved page sizes have to match. */
    /** 1 portrait, 2 landscape, 0 unknown: each orientation keeps its own saved layout. */
    static int orientation() {
        try {
            return ((android.content.Context) owner).getResources().getConfiguration().orientation;
        } catch (Throwable e) {
            return 0;
        }
    }

    private static volatile int lastCount;

    /** The page count the layout ended up with. */
    public static void count(int n) {
        lastCount = n;
    }

    /**
     * The saved table of contents holds page numbers already worked out for one layout, but its key
     * knew only the book. A change of orientation or font left the old pages in place, and the
     * chapter marks pointed at the wrong places until the key happened to change.
     */
    public static String outlineKey(String key) {
        try {
            final String tail = "-outline";
            if (key != null && key.endsWith(tail)) {
                return key.substring(0, key.length() - tail.length()) + "L" + layoutKey + "n" + lastCount + tail;
            }
        } catch (Throwable e) {
        }
        return key;
    }

    private static volatile boolean keySet;

    /** A book starts opening: the next layout names the saved sizes. */
    static void resetKey() {
        keySet = false;
    }

    public static void layout(int w, int h, int size) {
        // The book is laid out twice as it opens (the view's size, then the screen's). The sizes
        // are asked for after the first and saved after the second, so the first one names them:
        // a key that followed the last layout never matched on the next opening.
        if (!keySet) {
            keySet = true;
            // the height is left out: the view reports 2356 or 2400 from one opening to the next, and the
            // page count, which is part of the file name, already tells different layouts apart
            layoutKey = w + "s" + size + "e" + (enabled ? 1 : 0) + "f" + HEIGHT_FACTOR;
        }
        NoGapsCache.mark("page-count-start " + layoutKey);
    }

    private static File keyFile(PageCacheFile f) {
        return new File(f.getPath() + ".k");
    }

    /**
     * The per-page sizes of a book are saved once and reused, with the layout they were worked out
     * for beside them: with cropped pages they cost a load of every page to rebuild, which was
     * most of the wait on a long book that was already laid out.
     */
    public static boolean exists(PageCacheFile f) {
        boolean ok = false;
        try {
            if (f.exists()) {
                final File k = keyFile(f);
                if (k.isFile()) {
                    final BufferedReader r = new BufferedReader(new FileReader(k));
                    try {
                        ok = layoutKey.equals(r.readLine());
                    } finally {
                        r.close();
                    }
                }
            }
        } catch (Throwable e) {
            ok = false;
        }
        NoGapsCache.mark("page-count-done, sizes cached=" + ok);
        return ok;
    }

    public static void save(PageCacheFile f, CodecPageInfo[] infos) {
        f.save(infos);
        try {
            final FileWriter w = new FileWriter(keyFile(f));
            try {
                w.write(layoutKey);
            } finally {
                w.close();
            }
        } catch (Throwable e) {
        }
        NoGapsCache.mark("page-sizes-saved");
    }

    public static void fixInfo(MuPdfDocument doc, CodecPageInfo info, int index, boolean epub) {
        if (!enabled || info == null) {
            return;
        }
        try {
            MuPdfPage page = MuPdfPage.createPage(doc, index + 1);
            if (page != null) {
                info.height = page.getHeight();
                page.recycle();
            }
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private static boolean firstCrop = true;

    public static void crop(MuPdfPage page, RectF box) {
        if (!enabled) {
            return;
        }
        if (firstCrop) {
            firstCrop = false;
            NoGapsCache.mark("first-page-crop");
        }
        try {
            if (page.muPdfDocument == null || !ExtUtils.isTextFomat(page.muPdfDocument.getPath())) {
                return;
            }
            float[] c;
            long key = ((long) page.pageNumber << 40)
                    ^ ((long) Float.floatToIntBits(box.bottom - box.top) << 8)
                    ^ Float.floatToIntBits(box.right - box.left);
            String doc = docKey(page.muPdfDocument.getPath());
            synchronized (CROPS) {
                if (!doc.equals(curDoc)) {
                    saveLocked();
                    curDoc = doc;
                    loadLocked(doc);
                }
                c = CROPS.get(key);
            }
            if (c == null) {
                c = measure(page, box);
                synchronized (CROPS) {
                    if (doc.equals(curDoc)) {
                        CROPS.put(key, c);
                        dirty = true;
                        if (++added % 300 == 0) {
                            saveLocked();
                        }
                    }
                }
            }
            if (c.length == 2) {
                box.top = c[0];
                box.bottom = c[1];
            }
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    private static float[] measure(MuPdfPage page, RectF box) {
        float pw = box.right - box.left;
        float ph = box.bottom - box.top;
        float[] none = new float[0];
        if (pw <= 0 || ph <= 0 || page.isRecycled()) {
            return none;
        }
        int sw = 240;
        int sh = Math.max(1, Math.round(sw * ph / pw));
        float[] ctm = {sw / pw, 0, 0, sh / ph, -box.left * sw / pw, -box.top * sh / ph};
        int[] buf = new int[sw * sh];
        int color = MagicHelper.getBgColor();
        com.foobnix.sys.TempHolder.lock.lock();
        try {
            MuPdfPage.renderPageSafe(page.muPdfDocument, page.pageHandle, new int[]{0, 0, sw, sh}, ctm, buf,
                    Color.red(color), Color.green(color), Color.blue(color));
        } finally {
            com.foobnix.sys.TempHolder.lock.unlock();
        }
        int bg = buf[0];
        java.util.ArrayList<int[]> lines = new java.util.ArrayList<int[]>();
        int y = 0;
        while (y < sh) {
            if (ink(buf, y * sw, sw, bg)) {
                int st = y;
                while (y < sh && ink(buf, y * sw, sw, bg)) {
                    y++;
                }
                lines.add(new int[]{st, y - 1});
            } else {
                y++;
            }
        }
        if (lines.isEmpty()) {
            return none;
        }
        float row = ph / sh;
        float half = 0;
        float pitchPx = 0;
        if (lines.size() >= 3) {
            int n = lines.size();
            int[] pitch = new int[n - 1];
            int[] heights = new int[n];
            for (int i = 0; i < n; i++) {
                heights[i] = lines.get(i)[1] - lines.get(i)[0] + 1;
                if (i < n - 1) {
                    pitch[i] = lines.get(i + 1)[0] - lines.get(i)[0];
                }
            }
            java.util.Arrays.sort(pitch);
            java.util.Arrays.sort(heights);
            int p = pitch[pitch.length / 2];
            int h = heights[(heights.length * 3) / 4];
            half = Math.max(0, (p - h) / 2f);
            pitchPx = p;
        } else {
            int mh = 0;
            for (int[] l : lines) {
                mh = Math.max(mh, l[1] - l[0] + 1);
            }
            pitchPx = mh * 1.3f;
        }
        float first = lines.get(0)[0];
        float last = lines.get(lines.size() - 1)[1] + 1;
        // a natural page end leaves less than one line of blank; a bigger blank is a chapter/section
        // break, so keep (a limited part of) it instead of gluing the texts together
        float padTop = first > pitchPx * 1.5f ? Math.min(first, pitchPx * 3f) : half;
        float padBottom = (sh - last) > pitchPx * 1.5f ? Math.min(sh - last, pitchPx * 3f) : half;
        float top = Math.max(0, (first - padTop) * row);
        float bottom = Math.min(ph, (last + padBottom) * row);
        if (bottom - top < row * 4) {
            return none;
        }
        return new float[]{box.top + top, box.top + bottom};
    }

    private static boolean ink(int[] buf, int start, int w, int bg) {
        for (int x = 0; x < w; x++) {
            int c = buf[start + x];
            int d = Math.abs(Color.red(c) - Color.red(bg)) + Math.abs(Color.green(c) - Color.green(bg))
                    + Math.abs(Color.blue(c) - Color.blue(bg));
            if (d > 20) {
                return true;
            }
        }
        return false;
    }
}
