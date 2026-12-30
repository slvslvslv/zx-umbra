# Umbra

A 3D space flight game for the **ZX Spectrum 128, +2, +2A and +3**, in the tradition of the great 8-bit space traders.
Solid ships, shaded planets, nebulae and round explosions on an unmodified 3.5 MHz machine.

![Title screen](screenshots/title.png)

## Download

**[⬇ Download umbra.tap](https://github.com/slvslvslv/zx-umbra/raw/main/umbra.tap)** (version 1.1, 59 KB, one tape for all four machines)

**[⬇ Download umbra-plus3.dsk](https://github.com/slvslvslv/zx-umbra/raw/main/umbra-plus3.dsk)** (version 1.1, disk image for the Spectrum +3)

## In motion

Recorded at true speed: the GIFs show every picture for exactly as long as the Spectrum does.

| | |
|---|---|
| ![The four ships spinning on the title screen](gifs/ships.gif) The ships | ![The camera banks past a planet to the sun and a trader](gifs/camera.gif) Banking past a planet to the sun |
| ![A pirate flies over us](gifs/pirate.gif) A pirate passes above us | ![A police ship rolls over](gifs/police.gif) The police ship rolls |
| ![An alien ship turns in front of a planet](gifs/alien.gif) An alien turns | ![The hyperspace whirl](gifs/hyperspace.gif) Hyperspace, 50 pictures per second |

## How to start it

1. Open `umbra.tap` in a ZX Spectrum emulator, for example [Fuse](https://fuse-emulator.sourceforge.net/).
2. Set the machine to **Spectrum 128**, **+2**, **+2A** or **+3**. The game does not run on a 48K.
3. Choose **Tape Loader** in the Spectrum's menu, if the emulator does not start the tape by itself.
4. Press **Space** on the title screen.

At true tape speed loading takes about six minutes; most emulators can load faster.

On a **Spectrum +3**, insert `umbra-plus3.dsk` in drive **A:**, choose **Loader** from the +3 menu, and press **Space** at the title screen.

## The game

Launch, fight pirates and aliens, and collect the cargo they leave behind. Fly to the station and dock,
sell your cargo, repair and upgrade your ship. Then pick one of 32 stars on the map and jump.
The stars marked **DEADLY** are where the aliens wait.

The [printable station map (PDF)](umbra-station-map.pdf) shows jump routes, world production and station risk.

| | |
|---|---|
| ![Launch tunnel](screenshots/launch.png) Launch | ![Hyperspace](screenshots/hyperspace.png) Hyperspace |
| ![Fight with a pirate](screenshots/fight.png) Fight | ![Explosion](screenshots/explosion.png) Pirate down |
| ![Alien ships](screenshots/aliens.png) Aliens | ![Trader jet in front of a planet](screenshots/trader.png) Trader |
| ![Police ship beside a planet](screenshots/police.png) Police | ![Pirate beside a planet](screenshots/pirate.png) Pirate |
| ![Space station](screenshots/station.png) Station | ![Star map](screenshots/star-map.png) Star map |

## Controls

| Action | Keys |
|---|---|
| Steer | Q A O P, cursor keys, Kempston joystick or Kempston mouse |
| Fire, choose in menus | Space, 0 or joystick button |
| Rocket | M |
| Boost (not while enemies are near) | B or Enter |
| Jump to the chosen star | J or H |
| Invert up and down (in flight; press again to switch back) | I |

## Source code

The Z80 source is in [source](source). It compiles with sjasmplus alone.

## Good to know

- Speed: about 21–23 pictures per second in fights on average, 25–43 in open flight and 50 in hyperspace.
  With two big ships close by it is slower for a moment. On a +2A and +3 only the station's screens are a little slower.
- Tested in emulators only, not yet on a real Spectrum.
- The docking music is *The Blue Danube* by Johann Strauss.
- Not related to the other ZX Spectrum game called Umbra, by Darkside29Soft.

## Changes

What is new in each version: [CHANGELOG.md](CHANGELOG.md).

## Licence

[MIT](LICENSE): use, change and share the game and its source as you like.
