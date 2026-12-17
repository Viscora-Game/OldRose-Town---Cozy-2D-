// npm install sonrasi eklenti yamalari (postinstall). in-app-review 8.0.0, yeni Android Gradle eklentisinde
// kaldirilan proguard-android.txt'yi istiyor; ayni isi goren -optimize dosyasina cevrilir (minify kapali, etkisi yok).
import { readFileSync, writeFileSync, existsSync } from "node:fs";
const f = "node_modules/@capacitor-community/in-app-review/android/build.gradle";
if (existsSync(f)) { const s = readFileSync(f, "utf8"), y = s.replace("'proguard-android.txt'", "'proguard-android-optimize.txt'"); if (y !== s) { writeFileSync(f, y); console.log("yama: in-app-review proguard"); } }
