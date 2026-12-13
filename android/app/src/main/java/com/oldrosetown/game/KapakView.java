package com.oldrosetown.game;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.drawable.BitmapDrawable;
import android.util.DisplayMetrics;
import android.widget.ImageView;

/** Kapak görseli: ekranı doldurur, kabuk/index.html'deki object-position 30% 30% ile aynı yerden kırpar. */
public class KapakView extends ImageView {

    public KapakView(Context c) {
        super(c);
        BitmapFactory.Options o = new BitmapFactory.Options();
        DisplayMetrics d = c.getResources().getDisplayMetrics();
        o.inScaled = false;
        o.inSampleSize = Math.min(d.widthPixels, d.heightPixels) <= 800 ? 2 : 1; // küçük ekranda bellek harcama
        setImageBitmap(BitmapFactory.decodeResource(c.getResources(), R.drawable.kapak, o));
        setScaleType(ScaleType.MATRIX);
        setBackgroundColor(c.getColor(R.color.zemin));
    }

    private Bitmap resim() {
        return ((BitmapDrawable) getDrawable()).getBitmap();
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        float iw = resim().getWidth(), ih = resim().getHeight(), s = Math.max(w / iw, h / ih);
        Matrix m = new Matrix();
        m.setScale(s, s);
        m.postTranslate((w - iw * s) * .3f, (h - ih * s) * .3f);
        setImageMatrix(m);
    }
}
