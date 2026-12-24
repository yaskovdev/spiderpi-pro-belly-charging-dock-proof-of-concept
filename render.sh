#!/usr/bin/env bash
# Пересобирает картинки в renders/ из belly_charging_dock.scad.
# Нужен OpenSCAD: brew install --cask openscad@snapshot
set -euo pipefail
cd "$(dirname "$0")"
model=belly_charging_dock.scad
mkdir -p renders
rm -f renders/*.png

render() {
    local name=$1 size=$2
    shift 2
    openscad -o "renders/$name.png" --preview --imgsize="$size" --colorscheme=Tomorrow "$@" "$model"
}

render holder_section 1200,500 --projection=ortho --camera=0,0,2,90,0,0,75 -D 'view="holder_section"'
render holder_exploded 1000,900 --camera=70,-90,60,0,0,4 -D 'view="holder_exploded"'
render pad 1100,1000 --camera=0,-150,600,0,0,0 --viewall -D 'view="pad"'
render indicator_exploded 1100,900 --camera=110,-150,130,0,0,25 --viewall -D 'view="indicator_exploded"'
