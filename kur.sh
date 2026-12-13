# Oyunu kopyalar, APK derler ve bagli cihaza kurar
set -e; export MSYS_NO_PATHCONV=1; cd C:/Users/Acer/oldrose-android; node paketle.mjs; npx cap copy android | tail -1
cd android; export JAVA_HOME="C:/Program Files/Android/Android Studio/jbr"; ./gradlew.bat assembleDebug --offline -q
A=/c/Users/Acer/AppData/Local/Android/Sdk/platform-tools/adb.exe; timeout 60 $A install -r app/build/outputs/apk/debug/app-debug.apk | tail -1
$A shell am start -W -n com.oldrosetown.game/.KapakActivity | grep TotalTime; sleep 4; $A forward tcp:9333 localabstract:webview_devtools_remote_$($A shell pidof com.oldrosetown.game | tr -d '\r')
