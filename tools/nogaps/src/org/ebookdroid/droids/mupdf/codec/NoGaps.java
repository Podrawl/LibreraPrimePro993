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
import java.util.HashMap;
import org.ebookdroid.common.cache.PageCacheFile;
import org.ebookdroid.core.codec.CodecPageInfo;

/** Continuous reading: in scroll mode, text pages are cropped to their content and stacked with no gap. */
public final class NoGaps {
    private static final int HEIGHT_FACTOR = 2;
    public static volatile boolean enabled;
    private static final HashMap<Integer, float[]> CROPS = new HashMap<Integer, float[]>();

    private NoGaps() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getApplicationContext().getSharedPreferences("continuous_reading", Context.MODE_PRIVATE);
    }

    public static void enter(Context c) {
        boolean on = true;
        try {
            on = prefs(c).getBoolean("on", true);
        } catch (Throwable e) {
            e.printStackTrace();
        }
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
                    prefs(ctx).edit().putBoolean("on", checked).apply();
                }
            });
            cb.setTag("nogaps_option");
            parent.addView(cb, parent.indexOfChild(anchor) + 1);
        } catch (Throwable e) {
            e.printStackTrace();
        }
    }

    public static void leave() {
        enabled = false;
        clear();
    }

    public static void clear() {
        synchronized (CROPS) {
            CROPS.clear();
        }
    }

    public static int height(int h, boolean epub) {
        return enabled && epub ? h * HEIGHT_FACTOR : h;
    }

    public static float gap() {
        return enabled ? 0f : 3f;
    }

    public static boolean exists(PageCacheFile f) {
        return !enabled && f.exists();
    }

    public static void save(PageCacheFile f, CodecPageInfo[] infos) {
        if (!enabled) {
            f.save(infos);
        }
    }

    public static void fixInfo(MuPdfDocument doc, CodecPageInfo info, int index, boolean epub) {
        if (!enabled || !epub || info == null) {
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

    public static void crop(MuPdfPage page, RectF box) {
        if (!enabled) {
            return;
        }
        try {
            if (page.muPdfDocument == null || !ExtUtils.isTextFomat(page.muPdfDocument.getPath())) {
                return;
            }
            float[] c;
            synchronized (CROPS) {
                c = CROPS.get(page.pageNumber);
            }
            if (c == null) {
                c = measure(page, box);
                synchronized (CROPS) {
                    CROPS.put(page.pageNumber, c);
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
        MuPdfPage.renderPageSafe(page.muPdfDocument, page.pageHandle, new int[]{0, 0, sw, sh}, ctm, buf,
                Color.red(color), Color.green(color), Color.blue(color));
        int bg = buf[0];
        int first = -1;
        int last = -1;
        for (int y = 0; y < sh && first < 0; y++) {
            if (ink(buf, y * sw, sw, bg)) {
                first = y;
            }
        }
        if (first < 0) {
            return none;
        }
        for (int y = sh - 1; y >= first; y--) {
            if (ink(buf, y * sw, sw, bg)) {
                last = y;
                break;
            }
        }
        float row = ph / sh;
        float pad = 0.2f * Dips.spToPx(BookCSS.get().fontSizeSp);
        float top = Math.max(0, (first - 1) * row - pad);
        float bottom = Math.min(ph, (last + 2) * row + pad);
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
            if (d > 30) {
                return true;
            }
        }
        return false;
    }
}
