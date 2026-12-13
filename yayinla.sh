# Oyunun yeni surumunu paketleyip GitHub Pages'e gonderir (once index.html ve main.js icindeki v numarasini artir)
set -e; export PYTHONUTF8=1; python "C:/Users/Acer/OneDrive/Masaüstü/Touch Game/tools/bump_version.py" --check; cd /c/Users/Acer/oldrose-android; node paketle.mjs; cd yayin; git add -A; V=$(node -p "require('./surum.json').v")
git commit -q -m "Oldrose Town sürüm $V" ; git push -q origin main; echo "surum $V gonderildi"
