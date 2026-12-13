# Play Console icin imzali AAB uretir. Sifreyi yalniz sen girersin; hicbir dosyaya yazilmaz.
$ErrorActionPreference = 'Stop'
$env:JAVA_HOME = 'C:\Program Files\Android\Android Studio\jbr'
$bin = "$env:JAVA_HOME\bin"
$kok = 'C:\Users\Acer\oldrose-android'
$klasor = 'C:\Users\Acer\oldrose-anahtar'
$anahtar = "$klasor\oldrose-upload.jks"
if (-not (Test-Path $klasor)) { New-Item -ItemType Directory $klasor | Out-Null }
if (-not (Test-Path $anahtar)) {
  Write-Host 'Ilk kullanim: yukleme anahtari olusturuluyor. En az 6 karakterli bir sifre belirle ve guvenli bir yere yaz.' -ForegroundColor Yellow
  & "$bin\keytool.exe" -genkeypair -keystore $anahtar -alias upload -keyalg RSA -keysize 4096 -validity 10000 -dname 'CN=Viscora Game'
  if ($LASTEXITCODE -ne 0) { throw 'Anahtar olusturulamadi.' }
}
$kaynak = "$kok\android\app\build\outputs\bundle\release\app-release.aab"
if (-not (Test-Path $kaynak)) { throw 'Once AAB derlenmeli.' }
$hedef = "$kok\oldrose-town.aab"
Write-Host 'AAB imzalaniyor, anahtar sifreni gir:' -ForegroundColor Yellow
& "$bin\jarsigner.exe" -keystore $anahtar -sigalg SHA256withRSA -digestalg SHA-256 -signedjar $hedef $kaynak upload
if ($LASTEXITCODE -ne 0) { throw 'Imzalama basarisiz.' }
Write-Host "Hazir: $hedef" -ForegroundColor Green
