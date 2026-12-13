// js/ui.js icindeki piksel harfleri font.json olarak cikarir; font.py bunu yazi tipine cevirir
import { readFileSync, writeFileSync } from "node:fs";
const s = readFileSync("C:/Users/Acer/OneDrive/Masaüstü/Touch Game/js/ui.js", "utf8"), k = s.slice(0, s.indexOf("function textW"));
writeFileSync("font.json", JSON.stringify(new Function(k + "; return { GL, ACC };")()));
