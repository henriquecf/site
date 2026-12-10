"""Procedural black velvet pile for hencf.org: a seamless tile.

Fine directional pile (anisotropic band-pass noise, long along the nap), a soft
sheen variation (very low-frequency noise that slightly brightens and thickens
the pile), on #141010. Everything is made in the frequency domain on the
torus, so the tile is seamless by construction. The mean stays at #141010,
so text contrast on the velvet is unchanged.

usage: python -I make_velvet.py OUT.webp [--size 512] [--seed 7]
"""
import argparse
import numpy as np
from PIL import Image

p = argparse.ArgumentParser()
p.add_argument("out")
p.add_argument("--size", type=int, default=512)
p.add_argument("--seed", type=int, default=7)
p.add_argument("--angle", type=float, default=12.0)      # nap direction, degrees from vertical
p.add_argument("--across", type=float, default=0.30)     # pass band across the fibres (cycles/px)
p.add_argument("--along", type=float, default=0.035)     # pass band along the fibres (cycles/px)
p.add_argument("--pile", type=float, default=2.4)        # pile amplitude, 8-bit levels (std)
p.add_argument("--sheen", type=float, default=1.1)       # sheen amplitude, 8-bit levels (std)
p.add_argument("--sheen-scale", type=float, default=3.0) # sheen cycles per tile
p.add_argument("--quality", type=int, default=82)
a = p.parse_args()

N = a.size
rng = np.random.default_rng(a.seed)
fy, fx = np.meshgrid(np.fft.fftfreq(N), np.fft.fftfreq(N), indexing="ij")
t = np.deg2rad(a.angle)
u = fx * np.cos(t) - fy * np.sin(t)   # across the fibres
v = fx * np.sin(t) + fy * np.cos(t)   # along the fibres


def filtered(h):
    f = np.fft.fft2(rng.standard_normal((N, N))) * h
    f[0, 0] = 0
    out = np.real(np.fft.ifft2(f))
    return out / out.std()


# Fibres: narrow in v (long along the nap), wide in u, with the very lowest
# frequencies cut so the pile never clumps into blotches.
r = np.hypot(fx, fy)
pile = filtered(np.exp(-((u / a.across) ** 2 + (v / a.along) ** 2)) * (1 - np.exp(-((r / 0.02) ** 2))))
# A second, finer layer of short fibres for the nap's tips.
tips = filtered(np.exp(-((u / 0.45) ** 2 + (v / 0.12) ** 2)) * (1 - np.exp(-((r / 0.05) ** 2))))
pile = (0.75 * pile + 0.45 * tips)
pile /= pile.std()
# Sheen: a handful of soft swells across the tile.
sigma = a.sheen_scale / N
sheen = filtered(np.exp(-((r / sigma) ** 2)))

lum = a.pile * pile * (1 + 0.25 * sheen) + a.sheen * sheen
base = np.array([20.0, 16.0, 16.0])
warm = np.array([1.0, 0.86, 0.72])
rgb = base + lum[..., None] * warm
rgb += rng.uniform(-0.5, 0.5, rgb.shape)  # dither before rounding
rgb -= rgb.reshape(-1, 3).mean(0) - base  # keep the mean at #141010
img = Image.fromarray(np.clip(np.rint(rgb), 0, 255).astype(np.uint8), "RGB")
if a.out.endswith(".webp"):
    img.save(a.out, "WEBP", quality=a.quality, method=6)
else:
    img.save(a.out, optimize=True)
m = np.asarray(Image.open(a.out).convert("RGB")).reshape(-1, 3)
print(a.out, "mean", m.mean(0).round(2), "std", m.std(0).round(2), "min", m.min(0), "max", m.max(0))
