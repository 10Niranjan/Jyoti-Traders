"""Interim brand assets until the client's logo arrives.

Draws the storefront mark the login screen already uses (Material Icons,
Apache-2.0, from the Flutter SDK) in white on the app's saffron, and writes:
  - Android launcher icons (legacy + adaptive foreground) into android/.../res
  - play_store/icon_512.png and play_store/feature_graphic_1024x500.png

Run from the repo root:  python tool/brand/make_icons.py <path to materialicons-regular.otf>
Replace this whole script's output once the real logo exists.
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFont

SAFFRON = (0xD9, 0x58, 0x1F)
SAFFRON_DARK = (0xB8, 0x46, 0x1F)
WHITE = (255, 255, 255)
GLYPH = chr(0xF01E1)  # Icons.storefront_rounded
RES = "android/app/src/main/res"
DENSITIES = {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}
SS = 4  # supersampling for smooth edges


def glyph(icon_font, size, color=WHITE):
    """The storefront glyph, tightly cropped, `size` px tall."""
    font = ImageFont.truetype(icon_font, size * SS)
    l, t, r, b = font.getbbox(GLYPH)
    im = Image.new("RGBA", (r - l, b - t), (0, 0, 0, 0))
    ImageDraw.Draw(im).text((-l, -t), GLYPH, font=font, fill=color)
    scale = size / im.height
    return im.resize((round(im.width * scale), size), Image.LANCZOS)


def paste_center(canvas, im, cx=None, cy=None):
    cx = canvas.width // 2 if cx is None else cx
    cy = canvas.height // 2 if cy is None else cy
    canvas.alpha_composite(im, (cx - im.width // 2, cy - im.height // 2))


def legacy_icon(icon_font, px):
    """Pre-Android-8 icon: saffron circle, white mark."""
    big = Image.new("RGBA", (px * SS, px * SS), (0, 0, 0, 0))
    m = round(px * SS * 2 / 48)  # 2dp margin like Material legacy icons
    ImageDraw.Draw(big).ellipse((m, m, px * SS - m, px * SS - m), fill=SAFFRON)
    im = big.resize((px, px), Image.LANCZOS)
    paste_center(im, glyph(icon_font, round(px * 0.5)))
    return im


def adaptive_foreground(icon_font, px):
    """108dp canvas; the mark stays well inside the 66dp safe zone."""
    im = Image.new("RGBA", (px, px), (0, 0, 0, 0))
    paste_center(im, glyph(icon_font, round(px * 46 / 108)))
    return im


def save(im, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    im.save(path)
    print("wrote", path, im.size)


def main(icon_font):
    for name, k in DENSITIES.items():
        save(legacy_icon(icon_font, round(48 * k)), f"{RES}/mipmap-{name}/ic_launcher.png")
        save(adaptive_foreground(icon_font, round(108 * k)),
             f"{RES}/mipmap-{name}/ic_launcher_foreground.png")

    # Play Store icon: full-bleed square, Play rounds the corners itself.
    icon = Image.new("RGBA", (512, 512), SAFFRON + (255,))
    paste_center(icon, glyph(icon_font, 280))
    save(icon.convert("RGB"), "play_store/icon_512.png")

    # Feature graphic: saffron gradient, mark on the left, name + tagline.
    w, h = 1024, 500
    fg = Image.new("RGBA", (w, h))
    px = fg.load()
    for x in range(w):
        t = x / (w - 1)
        c = tuple(round(a + (b - a) * t) for a, b in zip(SAFFRON, SAFFRON_DARK))
        for y in range(h):
            px[x, y] = c + (255,)
    badge = Image.new("RGBA", (220 * SS, 220 * SS), (0, 0, 0, 0))
    ImageDraw.Draw(badge).ellipse((0, 0, 220 * SS, 220 * SS), fill=WHITE)
    badge = badge.resize((220, 220), Image.LANCZOS)
    paste_center(badge, glyph(icon_font, 120, SAFFRON))
    paste_center(fg, badge, cx=210, cy=h // 2)
    d = ImageDraw.Draw(fg)
    bold = ImageFont.truetype("assets/fonts/NotoSans-Bold.ttf", 64)
    reg = ImageFont.truetype("assets/fonts/NotoSans-Regular.ttf", 32)
    d.text((370, 160), "Jyoti Kirana Store", font=bold, fill=WHITE)
    d.text((372, 250), "Wholesale ordering for retailers", font=reg, fill=WHITE)
    d.text((372, 300), "Order  ·  Track  ·  Invoice", font=reg, fill=(255, 226, 207))
    save(fg.convert("RGB"), "play_store/feature_graphic_1024x500.png")


if __name__ == "__main__":
    main(sys.argv[1])
