#!/usr/bin/env bash
# Выгружает детали для печати в stl/ из belly_charging_dock.scad. Ошибки assert видны только при экспорте в STL или PNG.
# Нужен OpenSCAD: brew install --cask openscad@snapshot
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p stl
for part in contact_a_body contact_a_cap contact_b_body contact_b_cap pad_base pad_separator pad_outer_clamp pad_clamps indicator_box indicator_lid; do
    openscad --backend=manifold -o "stl/$part.stl" -D "view=\"print_$part\"" belly_charging_dock.scad
done
