#!/usr/bin/env python3
"""Render an animated ASCII cat to cat.gif (needs ImageMagick)."""
import os, subprocess, tempfile

def cat(eyes, tail, z):
    rows = [
        f"               {z[0]}",
        f"    /\\_____/\\ {z[1]}",
        f"   /         \\{z[2]}",
        f"  (   {eyes}   {eyes}   )",
        "  (     w     )",
        "   \\         /",
        f"   /         \\   {tail[0]}",
        f"  |           |  {tail[1]}",
        f"  |  |     |  | {tail[2]}",
        f"  (__|_____|__){tail[3]}",
    ]
    return "\n".join(r.ljust(24) for r in rows)

left = ["  _", " ( ", "  \\ \\", "___) )"]
mid = ["   |", "   |", "   / /", "___/ /"]
right = ["     _", "     ) ", "    / /", "____/ /"]
Z = [("  ", "  ", "  ")]
frames = [("o", left), ("o", mid), ("o", right), ("o", mid), ("o", left), ("-", mid), ("o", right), ("o", mid)]

here = os.path.dirname(os.path.abspath(__file__))
font = subprocess.check_output(["fc-match", "-f", "%{file}", "monospace"], text=True)
with tempfile.TemporaryDirectory() as tmp:
    pngs = []
    for i, (eyes, tail) in enumerate(frames):
        txt, png = f"{tmp}/{i}.txt", f"{tmp}/{i}.png"
        open(txt, "w").write(cat(eyes, tail, Z[0]))
        subprocess.run(["magick", "-size", "400x390", "xc:none", "-font", font, "-pointsize", "24",
                        "-fill", "#f5c2e7", "-annotate", "+10+30", "@" + txt, png], check=True)
        pngs.append(png)
    out = f"{here}/cat.gif"
    subprocess.run(["magick", "-dispose", "Background", "-delay", "30", *pngs, "-loop", "0", out], check=True)
    assert os.path.getsize(out) > 0
