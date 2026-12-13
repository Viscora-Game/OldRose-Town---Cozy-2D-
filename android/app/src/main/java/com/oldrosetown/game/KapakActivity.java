package com.oldrosetown.game;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;

/** Açılışın ilk karesi: oyun arkada hazırlanırken kapak hemen görünür. */
public class KapakActivity extends Activity {

    private boolean basladi;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        if (!isTaskRoot()) { // oyun zaten açık: simgeye basınca kaldığı yere dön
            finish();
            return;
        }
        KapakView v = new KapakView(this);
        setContentView(v);
        Ekran.tam(getWindow());
        v.getViewTreeObserver().addOnPreDrawListener(() -> {
            if (!basladi) {
                basladi = true;
                v.postDelayed(() -> { // kapak ekrana çizildikten sonra
                    startActivity(new Intent(this, MainActivity.class).addFlags(Intent.FLAG_ACTIVITY_NO_ANIMATION));
                    overridePendingTransition(0, 0);
                }, 60);
            }
            return true;
        });
    }

    @Override
    protected void onStop() {
        super.onStop();
        if (basladi) finish();
    }
}
