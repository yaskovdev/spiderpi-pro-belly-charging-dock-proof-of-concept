#!/usr/bin/env python3
"""Gerber и сверловка платы коврика для заказа (JLCPCB и т. п.).

Размеры берёт из belly_charging_dock.scad (строка «PCB {...}» в echo), поэтому плата всегда совпадает с гнездом основы.
Сверху открытая медь: диск (+) и кольцо (−), остальное под маской. Снизу две площадки проводов, переходные отверстия
соединяют их с медью сверху. Шелкографии нет.

    python3 tools/make_pcb_gerbers.py            # pcb/*.g?? , pcb/*.drl и pcb/belly_charging_pad_gerbers.zip
"""
import json
import re
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "pcb"
NAME = "belly_charging_pad"
MASK_EXPANSION = 0.05


def params():
    with tempfile.TemporaryDirectory() as tmp:
        echo = Path(tmp) / "pcb.echo"
        subprocess.run(["openscad", "-o", str(echo), "-D", 'view="none"', str(ROOT / "belly_charging_dock.scad")],
                       check=True, capture_output=True)
        m = re.search(r'ECHO: "PCB (\{.*\})"', echo.read_text())
    if not m:
        sys.exit("в echo нет строки PCB {...}")
    return json.loads(m.group(1).replace('\\"', '"'))


def c(v):
    return str(round(v * 1e6))


def xy(x, y):
    return f"X{c(x)}Y{c(y)}"


def header(function, polarity="Positive"):
    return ["%TF.GenerationSoftware,spiderpi-pro-belly-charging-dock,make_pcb_gerbers.py*%",
            f"%TF.FileFunction,{function}*%", f"%TF.FilePolarity,{polarity}*%",
            "%FSLAX46Y46*%", "%MOMM*%", "%LPD*%", "G01*"]


def disk_region(r):
    # полный круг одной дугой против часовой стрелки
    return ["G36*", f"{xy(r, 0)}D02*", "G75*", f"G03{xy(r, 0)}I{c(-r)}J0D01*", "G01*", "G37*"]


def front_contacts(p, grow=0.0):
    """Кольцо (тёмное), его середина (светлая), диск (тёмный)."""
    return (disk_region(p["ring_out"] + grow) + ["%LPC*%"] + disk_region(p["ring_in"] - grow) + ["%LPD*%"]
            + disk_region(p["disc_r"] + grow))


def rect_pads(p, grow=0.0):
    w, h = (s + 2 * grow for s in p["pad_size"])
    return [f"%ADD10R,{w:.4f}X{h:.4f}*%", "D10*"] + [f"{xy(*pad)}D03*" for pad in p["pads"]]


def vias(p):
    return [f"%ADD11C,{p['via_d']:.4f}*%", "D11*"] + [f"{xy(*v)}D03*" for group in p["vias"] for v in group]


def outline(p):
    r = p["pcb_d"] / 2
    return ["%ADD12C,0.1000*%", "D12*", f"{xy(r, 0)}D02*", "G75*", f"G03{xy(r, 0)}I{c(-r)}J0D01*", "G01*"]


def drill(p):
    lines = ["M48", "; plated vias, belly charging pad", "METRIC,TZ", f"T1C{p['via_drill']:.3f}", "%", "G90", "G05", "T1"]
    lines += [f"X{x:.4f}Y{y:.4f}" for group in p["vias"] for x, y in group]
    return "\n".join(lines + ["T0", "M30"]) + "\n"


def main():
    p = params()
    OUT.mkdir(exist_ok=True)
    layers = {
        f"{NAME}-F_Cu.gtl": header("Copper,L1,Top") + front_contacts(p) + vias(p),
        f"{NAME}-B_Cu.gbl": header("Copper,L2,Bot") + rect_pads(p) + vias(p),
        f"{NAME}-F_Mask.gts": header("Soldermask,Top", "Negative") + front_contacts(p, MASK_EXPANSION),
        f"{NAME}-B_Mask.gbs": header("Soldermask,Bot", "Negative") + rect_pads(p, MASK_EXPANSION),
        f"{NAME}-Edge_Cuts.gm1": header("Profile,NP") + outline(p),
    }
    files = {name: "\n".join(lines + ["M02*"]) + "\n" for name, lines in layers.items()}
    files[f"{NAME}.drl"] = drill(p)
    for old in OUT.glob(f"{NAME}*"):
        old.unlink()
    with zipfile.ZipFile(OUT / f"{NAME}_gerbers.zip", "w", zipfile.ZIP_DEFLATED) as z:
        for name, text in files.items():
            (OUT / name).write_text(text)
            z.writestr(name, text)
    print(f"плата Ø{p['pcb_d']}: диск r {p['disc_r']}, кольцо r {p['ring_in']}…{p['ring_out']}; {OUT / (NAME + '_gerbers.zip')}")


if __name__ == "__main__":
    main()
