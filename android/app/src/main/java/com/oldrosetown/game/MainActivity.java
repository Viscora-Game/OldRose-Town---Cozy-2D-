package com.oldrosetown.game;

import android.os.Bundle;
import android.view.ViewGroup;
import android.webkit.WebView;
import androidx.activity.OnBackPressedCallback;
import com.getcapacitor.BridgeActivity;
import com.getcapacitor.WebViewListener;

public class MainActivity extends BridgeActivity {

    private KapakView kapak;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        Ekran.tam(getWindow());
        super.onCreate(savedInstanceState);
        // Sayfa çizilene kadar kapak üstte kalır; aynı görseli sayfa da gösterdiği için geçiş fark edilmez
        kapak = new KapakView(this);
        ((ViewGroup) getWindow().getDecorView()).addView(kapak, new ViewGroup.LayoutParams(-1, -1)); // en dışta: sistem çubuğu boşluklarından etkilenmez
        getBridge().addWebViewListener(new WebViewListener() {
            @Override
            public void onPageLoaded(WebView w) {
                w.postVisualStateCallback(1, new WebView.VisualStateCallback() {
                    @Override
                    public void onComplete(long id) {
                        w.postDelayed(() -> kapagiKaldir(), 350); // sistem çubukları da kaybolsun
                    }
                });
            }
        });
        kapak.postDelayed(this::kapagiKaldir, 8000);
        Ekran.tam(getWindow());
        // Geri tuşunu önce oyuna sor (js/main.js içindeki geri)
        getOnBackPressedDispatcher().addCallback(this, new OnBackPressedCallback(true) {
            @Override
            public void handleOnBackPressed() {
                getBridge().getWebView().evaluateJavascript("typeof geri === 'function' && geri()", r -> {
                    if (!"true".equals(r)) moveTaskToBack(true);
                });
            }
        });
    }

    private void kapagiKaldir() {
        if (kapak == null) return;
        ((ViewGroup) kapak.getParent()).removeView(kapak);
        kapak = null;
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) Ekran.tam(getWindow());
    }
}
