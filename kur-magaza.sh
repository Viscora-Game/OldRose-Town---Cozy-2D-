# Magaza (release) derlemesini deneme imzasiyla tablete kurar; AAB'yi de tazeler
set -e; export MSYS_NO_PATHCONV=1; cd C:/Users/Acer/oldrose-android; node paketle.mjs; npx cap copy android | tail -1
cd android; export JAVA_HOME="C:/Program Files/Android/Android Studio/jbr"; ./gradlew.bat assembleRelease bundleRelease --offline -q 2>&1 | grep -v "^Note" || true
O=app/build/outputs/apk/release; "$JAVA_HOME/bin/java" -jar C:/Users/Acer/AppData/Local/Android/Sdk/build-tools/36.1.0/lib/apksigner.jar sign --ks C:/Users/Acer/.android/debug.keystore --ks-pass pass:android --out $O/deneme.apk $O/app-release-unsigned.apk
A=/c/Users/Acer/AppData/Local/Android/Sdk/platform-tools/adb.exe; timeout 60 $A install -r $O/deneme.apk | tail -1; $A shell am start -W -n com.oldrosetown.game/.KapakActivity | grep TotalTime; sleep 4
