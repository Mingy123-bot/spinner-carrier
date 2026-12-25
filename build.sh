#!/bin/sh
# Usage: ./build.sh   -> carrier.glb, preview.png, blueprint.svg, parts/carrier.stl
set -e
cd "$(dirname "$0")"
S="npx -y sculta-3d"
mkdir -p parts

# assembly render + clearances (the reference spinner solids are only for these checks)
$S eval --scene --strict --out carrier.glb --render preview.png --view quad --draw blueprint.svg carrier.sculta

# printable part only: drop the reference geometry, flip so the pins point up, sit on the bed
grep -v '^clearance' carrier.sculta > /tmp/spinner_carrier_part.sculta
printf '%s\n' 'del("frame")' 'del("sun")' 'del("planet0")' 'del("planet1")' 'del("planet2")' \
  'del("planet3")' 'del("planet4")' 'del("planet5")' \
  'carrier = carrier | rot(180,0,0) | align_z0(0)' >> /tmp/spinner_carrier_part.sculta
$S eval --scene --strict --out parts/carrier.stl /tmp/spinner_carrier_part.sculta | tail -4
