// Oyunu tek dosyalik pakete cevirir: www/ (uygulamanin icine) ve yayin/ (GitHub Pages)
// Kullanim: node paketle.mjs           -> surum, index.html icindeki ?v= numarasidir
import { readFileSync, writeFileSync, rmSync, mkdirSync, copyFileSync, readdirSync } from "node:fs";
import { createHash } from "node:crypto";
const src = process.env.OYUN || "C:/Users/Acer/OneDrive/Masaüstü/Touch Game/", oku = f => readFileSync(src + f, "utf8").replace(/\r\n/g, "\n");
const KABUK = 1; // paketin calismasi icin gereken en dusuk uygulama surumu (yeni yerel ozellik gerekirse artir)
const html = oku("index.html"), files = [...html.matchAll(/<script src="(js\/[^"?]+)\?v=(\d+)"><\/script>/g)], v = +process.env.SURUM || +files[0][2];
const css = html.match(/<style>([\s\S]*?)<\/style>/)[1], body = html.match(/<body>([\s\S]*?)<\/body>/)[1].replace(/<script[\s\S]*?<\/script>|<!--[\s\S]*?-->/g, "").trim();
let js = files.map(f => oku(f[1])).join("\n;\n").replace(/VER = "\?v=\d+"/, `VER = "?v=${v}"`);
// Gorsel listesini oyunun kendisinden al: SRC tanimini ve SRC'ye ekleme yapan satirlari calistir
const ana = oku("js/main.js").split("\n"), i0 = ana.findIndex(l => /\bSRC = \{/.test(l)), i1 = ana.findIndex((l, i) => i >= i0 && /^\};|\};?\s*$/.test(l) && (i > i0 || /\};/.test(l)));
const ekler = files.flatMap(f => oku(f[1]).split("\n")).filter(l => /\bSRC\[|Object\.assign\(SRC/.test(l) && !/new Image/.test(l));
const SRC = new Function(ana.slice(i0, i1 + 1).join("\n") + "\n" + ekler.join("\n") + "\nreturn SRC;")(), img = {};
for (const s of Object.values(SRC)) img[s] = "data:image/png;base64," + readFileSync(src + "assets/bloomseed/" + s).toString("base64");
const ses = Object.fromEntries(readdirSync(src + "assets/ses").filter(f => f.endsWith(".ogg")).map(f => [f.slice(0, -4), "data:audio/ogg;base64," + readFileSync(src + "assets/ses/" + f).toString("base64")]));
const paket = JSON.stringify({ v, kabuk:KABUK, css, body, js, img, ses, gizlilik:readFileSync("yayin/gizlilik.html", "utf8") }), sha = createHash("sha256").update(paket).digest("hex");
rmSync("www", { recursive:true, force:true }); mkdirSync("www"); writeFileSync("www/index.html", readFileSync("kabuk/index.html", "utf8").replace("/*GUNCELLE*/", () => oku("js/guncelle.js"))); copyFileSync("kabuk/kapak.webp", "www/kapak.webp"); writeFileSync("www/paket.json", paket);
for (const f of readdirSync("yayin")) if (/^paket-\d+\.json$/.test(f)) rmSync("yayin/" + f);
writeFileSync(`yayin/paket-${v}.json`, paket); writeFileSync("yayin/surum.json", JSON.stringify({ v, kabuk:KABUK, dosya:`paket-${v}.json`, sha, boy:Buffer.byteLength(paket) }) + "\n");
console.log(`surum ${v}: ${files.length} js, ${Object.keys(img).length} gorsel, ${(paket.length / 1024).toFixed(0)} KB`);
