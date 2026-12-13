import json, base64, io
from fontTools.fontBuilder import FontBuilder
from fontTools.pens.ttGlyphPen import TTGlyphPen
d = json.load(open("font.json", encoding="utf8")); GL, ACC = d["GL"], d["ACC"]; U = 100
def px(ch):
    b, a = ACC.get(ch, [ch, None]); g = GL[b]; w = len(g[0]); m = w >> 1; P = set()
    for j, r in enumerate(g):
        for i, c in enumerate(r):
            if c == "#": P.add((i, 6 - j))
    if a == "c": P |= {(m, -1), (m, -2)}
    if a in ("d", "u"): P.add((0, 8))
    if a == "u": P.add((w - 1, 8))
    if a == "h": P.add((1, 8))
    if a == "b": P |= {(1, 8), (2, 8)}
    return P, w
def glyph(P):
    pen = TTGlyphPen(None)
    for y in sorted({p[1] for p in P}):
        xs = sorted(x for x, yy in P if yy == y); i = 0
        while i < len(xs):
            j = i
            while j + 1 < len(xs) and xs[j + 1] == xs[j] + 1: j += 1
            a, b = xs[i] * U, (xs[j] + 1) * U
            pen.moveTo((a, y * U)); pen.lineTo((a, (y + 1) * U)); pen.lineTo((b, (y + 1) * U)); pen.lineTo((b, y * U)); pen.closePath(); i = j + 1
    return pen.glyph()
chars = [c for c in GL if len(c) == 1] + list(ACC)
names = {c: "u%04X" % ord(c) for c in chars}; glyphs = {".notdef": glyph(set()), "space": glyph(set())}; met = {".notdef": (300, 0), "space": (300, 0)}; cmap = {32: "space"}
low = {"I": "ı", "İ": "i"}
for c in chars:
    P, w = px(c); glyphs[names[c]] = glyph(P); met[names[c]] = ((w + 1) * U, min(x for x, _ in P) * U); cmap[ord(c)] = names[c]
    l = low.get(c, c.lower())
    if len(l) == 1: cmap[ord(l)] = names[c]
fb = FontBuilder(1000, isTTF=True); fb.setupGlyphOrder(list(glyphs)); fb.setupCharacterMap(cmap); fb.setupGlyf(glyphs); fb.setupHorizontalMetrics(met)
fb.setupHorizontalHeader(ascent=1000, descent=-300); fb.setupNameTable({"familyName": "Oldrose Pixel", "styleName": "Regular"}); fb.setupOS2(sTypoAscender=1000, sTypoDescender=-300, usWinAscent=1000, usWinDescent=300); fb.setupPost()
f = io.BytesIO(); fb.font.flavor = "woff"; fb.save(f); b = base64.b64encode(f.getvalue()).decode(); print(len(b), "bayt")
p = "yayin/gizlilik.html"; s = open(p, encoding="utf8").read()
import re
style = """<style>
@font-face{font-family:"Oldrose Pixel";src:url(data:font/woff;base64,%s) format("woff")}
*{box-sizing:border-box}
html{background:#4fae6b}
body{margin:0;padding:28px 12px 40px;color:#5a2620;font:17px/1.65 system-ui,sans-serif;background:#5fce74 repeating-linear-gradient(90deg,#68db7d 0 32px,#62d477 32px 64px)}
main{max-width:760px;margin:0 auto;background:#fff1d6;padding:30px 24px 34px;border:4px solid #000;box-shadow:inset 0 4px #fff,inset 0 -8px #eccfa8,0 0 0 4px #e78960,0 0 0 8px #000}
h1,h2,nav a{font-family:"Oldrose Pixel",monospace;font-weight:400;text-transform:uppercase}
h1{margin:0 0 20px;padding:16px 14px 14px;font-size:30px;line-height:1.3;text-align:center;color:#fff3b0;background:#b8566f;border:4px solid #000;box-shadow:inset 0 4px #cf6f86,inset 0 -6px #8f3d55}
h2{margin:30px 0 6px;font-size:24px;line-height:1.3;color:#a8394f;border-bottom:4px solid #eccfa8;padding-bottom:6px}
p{margin:8px 0}a{color:#a8394f;text-underline-offset:3px}
nav{display:flex;gap:12px;justify-content:center;margin-bottom:24px}
nav a{padding:10px 18px 8px;font-size:20px;color:#0d4a3c;text-decoration:none;background:#5fce74;border:4px solid #000;box-shadow:inset 0 4px #a4f08f,inset 0 -6px #34a26a}
nav a:focus-visible{outline:4px solid #fbd25f}
hr{border:0;border-top:4px dashed #e0b48c;margin:44px 0}
@media(max-width:480px){h1{font-size:24px}main{padding:22px 16px 28px}}
</style>""" % b
s = re.sub(r"<style>[\s\S]*?</style>", lambda m: style, s); s = s.replace("</a> · <a", "</a><a"); open(p, "w", encoding="utf8", newline="\n").write(s)
