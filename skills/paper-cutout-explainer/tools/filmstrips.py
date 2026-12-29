#!/usr/bin/env python3
"""Put a wall of old film strips behind the editor in scene 2, instead of the green backdrop. Drawn in code, no image model.

    filmstrips.py <project name or folder> [seed]

Rewrites assets/img/raw.jpg (the uncut picture) and rawhole.webp (the same with the editor punched out). Both keep their size, so
the cut line in raw.json still fits. Run it once per project, then: make.py build <project>"""
import os, pathlib, sys
import cv2, numpy as np

if len(sys.argv) < 2: sys.exit(__doc__)
D = pathlib.Path(sys.argv[1])
if not (D / "film.json").exists(): D = pathlib.Path(os.environ.get("REELS_HOME", os.path.expanduser("~/reels"))) / sys.argv[1]
A = D / "assets" / "img"
if not (A / "raw.jpg").exists(): sys.exit(f"no assets/img/raw.jpg in {D}")
rng = np.random.default_rng(int(sys.argv[2]) if len(sys.argv) > 2 else 11)
TINTS = [(70, 78, 150), (92, 122, 168), (84, 100, 122), (74, 92, 140)]      # BGR: faded reds, ambers and browns


def load(name):
    im = cv2.imread(str(A / name), cv2.IMREAD_UNCHANGED)
    if im is None: sys.exit(f"cannot read {A / name}")
    return im


def pictures():
    """small duotone frames, cropped from the film's own cutouts laid over its sky"""
    sky = load("sky.jpg")[..., :3]; out = []
    for n in ("hall", "houses", "tower", "tv", "plane", "camera", "oak"):
        c = load(n + ".webp").astype(np.float32); h, w = c.shape[:2]
        for _ in range(3):
            cw = int(w * rng.uniform(.5, .95)); ch = min(h, int(cw * .74)); x = rng.integers(0, w - cw + 1); y = rng.integers(0, h - ch + 1)
            p = cv2.resize(c[y:y + ch, x:x + cw], (150, 111), interpolation=cv2.INTER_AREA); a = p[..., 3:4] / 255
            bg = cv2.resize(sky, (150, 111), interpolation=cv2.INTER_AREA).astype(np.float32)
            g = cv2.cvtColor((p[..., :3] * a + bg * (1 - a)).astype(np.uint8), cv2.COLOR_BGR2GRAY).astype(np.float32) / 255
            out.append(np.clip(g[..., None] * np.array(TINTS[rng.integers(len(TINTS))], np.float32) * 1.25 + 12, 0, 255))
    return out


def strip(H, pics):
    """one vertical strip: black film, two rows of sprocket holes, a picture in every frame"""
    W = 206; s = np.full((H, W, 3), (20, 22, 26), np.float32); y = -int(rng.integers(0, 120))
    while y < H:
        p = pics[rng.integers(len(pics))]; a, b = max(0, y), min(H, y + 111)
        if b > a: s[a:b, 28:178] = p[a - y:b - y]
        y += 123
    for y in range(-int(rng.integers(0, 30)), H, 31):
        for x in (7, 187): cv2.rectangle(s, (x, y), (x + 12, y + 17), (150, 176, 190), -1, cv2.LINE_AA)
    return s


def wall(W, H):
    big = int(np.hypot(W, H)) + 260; canvas = np.full((big, big, 3), (34, 40, 52), np.float32); pics = pictures(); x = 0
    while x < big:
        s = strip(big, pics); w = min(s.shape[1], big - x); canvas[:, x:x + w] = s[:, :w] * rng.uniform(.8, 1.05); x += s.shape[1] + int(rng.integers(4, 16))
    M = cv2.getRotationMatrix2D((big / 2, big / 2), 5, 1); M[0, 2] += (W - big) / 2; M[1, 2] += (H - big) / 2
    c = cv2.warpAffine(canvas, M, (W, H), flags=cv2.INTER_AREA, borderValue=(34, 40, 52)); c = cv2.GaussianBlur(c, (0, 0), 1.1)
    yy, xx = np.mgrid[0:H, 0:W]; v = 1 - .42 * (((xx / W - .5) * 2) ** 2 + ((yy / H - .5) * 2) ** 2) / 2      # darker corners, so the editor stands out
    return np.clip(c * 1.12 * v[..., None] + rng.normal(0, 4, (H, W, 1)), 0, 255)


raw = load("raw.jpg")[..., :3].astype(np.float32); hole = load("rawhole.webp"); H, W = raw.shape[:2]
b, g, r = raw[..., 0], raw[..., 1], raw[..., 2]; ex = g - np.maximum(r, b)
if (ex > 40).mean() < .1: sys.exit("raw.jpg has no green backdrop left: this was run already, or the picture was swapped. Nothing changed.")
t = np.clip((ex - 10) / 40, 0, 1); keep = 1 - t * t * (3 - 2 * t)                # the same green key as cut.py
fg = np.dstack([b, np.where(ex > 0, g - ex * .92, g), r]); bg = wall(W, H)
out = np.clip(fg * keep[..., None] + bg * (1 - keep[..., None]), 0, 255).astype(np.uint8)
cv2.imwrite(str(A / "raw.jpg"), out, [cv2.IMWRITE_JPEG_QUALITY, 92])
cv2.imwrite(str(A / "rawhole.webp"), np.dstack([out, hole[..., 3]]), [cv2.IMWRITE_WEBP_QUALITY, 90])
print(f"film strips behind the editor: {A / 'raw.jpg'} ({W} x {H})")
