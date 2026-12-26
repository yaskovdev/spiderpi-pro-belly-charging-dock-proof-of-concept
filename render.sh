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

render contact_a_section 1200,800 --projection=ortho --camera=0,0,4,90,0,0,90 -D 'view="contact_a_section"'
render contact_a_view 1000,800 --camera=0,0,4,55,0,150,110 -D 'view="contact_a_view"'
render contact_a_exploded 900,1200 --camera=60,80,50,0,0,20 --viewall -D 'view="contact_a_exploded"'
render contact_b_section 1200,800 --projection=ortho --camera=0,0,4,90,0,0,110 -D 'view="contact_b_section"'
render contact_b_view 1000,800 --camera=0,0,4,55,0,30,120 -D 'view="contact_b_view"'
render contact_b_exploded 900,1200 --camera=60,-80,50,0,0,20 --viewall -D 'view="contact_b_exploded"'
render belly_layout 700,1000 --projection=ortho --camera=0,0,300,0,0,0 --viewall -D 'view="belly_layout"'
render pad 1100,1000 --camera=0,-150,600,0,0,0 --viewall -D 'view="pad"'
render pad_base 1200,900 --camera=0,0,0,40,0,0,480 -D 'view="pad_base"'
render pad_exploded 1200,900 --camera=0,0,0,55,0,25,520 -D 'view="pad_exploded"'
render indicator_exploded 1100,900 --camera=110,-150,130,0,0,25 --viewall -D 'view="indicator_exploded"'
