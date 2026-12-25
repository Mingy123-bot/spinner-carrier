# spinner-carrier — 3:1 output carrier for the FAST-Cogs 6-planet planetary spinner

Attachment for the print-in-place spinner in `FAST-CogsPlanetaryGearsFidgetSpinner.3mf`
(the 6-planet one). The spinner has a real reduction; this part turns that reduction into a
usable output: it drops on top, takes the 6 planet centres + the sun's bore, and rotates with
the planets' orbit at **1/3 of the sun's speed**.

```
./build.sh          # needs only: npx -y sculta-3d
```

| file | what |
|---|---|
| `carrier.sculta` | parametric source + the reference spinner as simplified solids for fit checks |
| `parts/carrier.stl` | the print: Ø52 × 8.7 mm, pins up, sits on the bed |
| `carrier.glb` / `preview.png` / `blueprint.svg` | assembly render (carrier on the reference geometry) |

## What the 3mf actually is (deciphered from its meshes)

All gears are **24 DP** (`m = 25.4/24 = 1.0583 mm`) on z 0…12, Ø68 frame:

| part | teeth | radii measured | note |
|---|---|---|---|
| frame (fixed) | **48T internal** | tips 23.91, roots 27.00 | held by hand, 7-lobe outer knurl |
| sun (input) | **24T external** | roots 11.60, tips 13.69 | bore has a 24-spline finger grip, r 8.56…10.00 |
| planets ×6 | **12T** | body ≤ 6.80, flange 7.34 at z 10…11 | socket: 10-lobe spline, r 2.05…3.05, through bore |

- `Zr = Zs + 2·Zp` → 48 = 24 + 24 ✓, centre distance `m(Zs+Zp)/2 = 19.05` ✓ (matches the 3mf transforms)
- 6 planets at **30° + 60°·k** (their axes sit at r = 19.05, not on the 0/60/… axes)
- `(Zs+Zp)/6 = 6` integer ✓ so all six meshes stay in phase
- **ratio: ring fixed, sun in, planets' orbit out = 1 + Zr/Zs = 1 + 48/24 = 3.000 : 1**
  (this is what I got wrong first time round — the frame is the fixed member and the sun is
  driven from its finger bore, so the planets *do* orbit at 1/3 speed; the original just never
  takes that orbit out anywhere)

The teeth on the reference are not straight spurs — the tooth crest radius varies along z
(a curved/profile-shifted form, ~24 DP involute in the middle). That does not change the ratio
or the interfaces, and this part only touches the sockets, the sun bore and the frame's top
face, all of which are plain cylinders.

## The attachment

- **6 pins** Ø3.5 into the planet sockets (socket min r 2.05 → 0.30 clearance), 5 mm deep
- **centre boss** Ø16.6 in the sun's bore (bore min r 8.56 → 0.26 clearance), 6 mm deep,
  so the carrier is coaxial with the sun and does not touch the sun's splines
- **rim ring** r 20…26 sits on the frame's top face (the fixed part) — that is the only
  deliberate contact, so the carrier's height and centring are set by the frame + sun bore
  while everything over the sun and the planets is relieved (0.6 mm over the sun, 1.2 mm over
  the planet tops) so nothing rubs on the rotating gears
- **48 grip flutes** on the rim (Ø52) so you can hold the output and feel the 3:1 against the
  sun, and an engraved pointer groove on the top face to read it
- Not held down axially — it rests in place (pins in 6 sockets + boss in the bore). Turn it
  upside down and it falls off; nothing in the reference gives an undercut to snap into.

## Verified (printed by ./build.sh)

- carrier `WT=ok NM=0`; reference solids and the assembled scene are watertight too
- carrier ↔ frame: **CONTACT 0.000** (deliberate: the rim rests on the frame's top face)
- carrier ↔ sun: **CLEAR 0.260** (boss in the bore)
- carrier ↔ each of the 6 planets: **CLEAR 0.200** (relief edge at r 7.0 vs planet body 6.8;
  the pin itself has 0.30)
- STL: 5748 tris, 0 non-manifold edges, min z = 0, 4.5 cm³

## Print

0.4 nozzle, 0.2 mm layers, 3 walls, 15 % infill, no supports. The STL is already flipped:
the plate's flat top face is on the bed, the 6 pins and the centre boss point up. Drop it on
the spinner pins-down; the planets' socket mouths are chamfered (r 3.65 at the face) so the
pins find the holes even if you are 1 mm off — wriggle it until it seats.

## Deliberate approximations

- The reference spinner in `carrier.sculta` is simplified (plain cylinders at the measured
  radii: frame 23.91…33.99, sun 8.56…13.69, planets 6.80 + 7.34 flange, sockets 2.05) — good
  enough for the three fits that matter (boss / pins / rest face) and for the render, not a
  copy of the gear teeth.
- Round pins in a 10-lobe socket: the pins locate to 0.3 mm, they do not follow the spline
  shape (the lobes' phase differs planet to planet anyway, since each planet sits at a
  different mesh phase).
- No retention clips, no screws, no bearing surface — hand-turned demo.
