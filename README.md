<h1 align="center">Virtua Striker for New Nintendo 3DS</h1>
<p align="center"><strong>Two minutes on the clock. Unlimited credits.</strong></p>
<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#features">Features</a> ·
  <a href="#controls">Controls</a> ·
  <a href="docs/BUILD.md">Build guide</a> ·
  <a href="#credits">Credits</a> ·
  <a href="README.pt-BR.md">Português</a>
</p>
<p align="center"><img src="docs/vs3ds-1.3.png" width="900" alt="Virtua Striker on a New Nintendo 3DS under stadium floodlights"></p>

**vs3ds** brings SEGA AM2’s original *Virtua Striker* (Model 2B, Rev A) to the New Nintendo 3DS family. Pick your team, chase a last-minute winner and watch the replay. No coins needed.

> [**1.3 Final · Download builder and patch**](https://github.com/man-overb0ard/vs3ds/releases/tag/v1.3) · Bring your own Rev A arcade dump.

## Features

- Native ARM11 code generated on your computer, with 3D rendering on the PICA200.
- Keep the action on the top screen and follow the score, clock and radar below. Press SELECT to put everything on one screen.
- Choose Easy, Normal, Hard or Coin Eater at startup. The first launch defaults to Normal.
- Free play, pause, goal replays and the end-of-match Goal Rush sequence.
- Widescreen is the default on first launch. ZL toggles the original 4:3 view. Existing 1.2 preferences carry over.
- Move the 3D slider to adjust depth on New Nintendo 3DS and XL. Slide it down to return to 2D. New Nintendo 2DS XL plays in 2D.
- Quit with HOME to save your confirmed difficulty, widescreen, Performance Mode, FPS counter and bottom screen preferences in `settings.txt`.
- The full stadium returns with both tiers of stands. Team selection, the tournament bracket and name entry now have widescreen backgrounds.

### Performance Mode on the fly

Press **ZR** during play to hide the crowd flags and their poles, the rotating advertising boards behind both goals and the floodlight towers. This reduces the amount of stadium geometry the game processes. Both tiers, all four corner flags and the goal nets stay in place.

Press **ZR** again to restore the details without restarting the match. The mode starts off. Try it with 3D or widescreen enabled and press **X** to compare the frame rate. Results vary by scene.

## Installation

**Hardware** · New Nintendo 3DS, New Nintendo 3DS XL or New Nintendo 2DS XL with custom firmware. Original 3DS and 2DS models are unsupported.

**Computer** · Windows x64, Linux or macOS with Docker, internet access and at least 8 GB of memory available to Docker. See the [setup guide](docs/BUILD.md) before your first build.

Building takes about **15–30 minutes**, depending on your computer. The first run may take longer while Docker downloads the toolchain image.

1. Download `vs3ds-builder-1.3.zip` and `vs3ds-1.3-final-release.patch` from [Releases](https://github.com/man-overb0ard/vs3ds/releases/tag/v1.3). Extract the builder ZIP.
2. Put your own **Rev A** arcade dump in `rom/vstriker.zip`. Leave it zipped.
3. Place `vs3ds-1.3-final-release.patch` in the builder’s `patches/` folder. Keep exactly one `.patch` file there.
4. Start Docker. On Windows, double-click `build.bat`. On Linux or macOS, run `bash build.sh` from the project folder.
5. When the builder reports **DONE**, copy the `3ds` and `cias` folders from `sdcard/` to the root of your SD card. Merge existing folders.
6. Install `cias/vstriker.cia` with FBI. For sound, use Rosalina to dump the DSP firmware if `sdmc:/3ds/dspfirm.cdc` is missing.

The builder produces the installer and game data locally. Keep both on your own device. The original ZIP stays on your computer.

### SD card layout

**Keep both `vstriker` folders, one inside the other.** All eight `.bin` files belong in `sdmc:/3ds/vstriker/vstriker/`. Copy the contents of `sdcard/` directly to the root of the card, without creating an extra `sdcard` folder.

```text
SD:/
|-- 3ds/
|   |-- dspfirm.cdc
|   `-- vstriker/
|       `-- vstriker/
|           |-- program.bin
|           |-- main_data.bin
|           |-- copro_tables.bin
|           |-- copro_data.bin
|           |-- polygons.bin
|           |-- textures.bin
|           |-- sound_program.bin
|           `-- samples.bin
`-- cias/
    `-- vstriker.cia
```

## Controls

| Button | In possession | Defending | Ball in the air |
| --- | --- | --- | --- |
| Circle Pad / D-pad | Move | Move | Move |
| A | Shoot | — | Direct shot |
| B | Long pass / cross | — | Long header |
| Y | Short pass | Slide tackle | Short header |

Use **↑ / ↓** to select difficulty and **START** to confirm. During a match, **START** pauses or resumes, **SELECT** toggles the bottom screen and **HOME** quits.

| Shortcut | Action |
| --- | --- |
| **ZL** | Switch between 4:3 and widescreen during play. |
| **ZR** | Toggle Performance Mode during play. |
| **X** | Show or hide the frame rate. The yellow number updates once a second. |
| **L + R** | On the team selection screen, press both together once to unlock and select **F.C. SEGA**. |

The shortcut enters the arcade code for you. It presses START on **Spain → England → Germany → Argentina**, then selects F.C. SEGA below Korea. Allow about a second for the cursor to finish moving.

## Building

The [builder](scripts/build-inside.sh) checks out [the upstream 3DS port at d241e47](https://github.com/KClough/Sega-Model2-recomp-3ds/tree/d241e4720495f3b72fe7a25faf8e9208091f841f), applies one cumulative patch and recompiles your copy inside Docker. See the [build guide](docs/BUILD.md) for Windows setup, progress checks and troubleshooting.

## Credits

- **João Boccoli** — project direction, design and testing on hardware.
- **SEGA AM2** — original arcade game.
- [KClough](https://github.com/KClough/Sega-Model2-recomp-3ds) — New 3DS port foundation.
- [RetroValou](https://github.com/RetroValou/Sega-Model2-recomp-PSVita) and [reModel](https://github.com/asdfgasfhsn/reModel) — Model 2 recompilation work and references.
- **ChatGPT / Codex and Claude** — programming and debugging under João’s direction.

## Legal notice

Unofficial fan project, unaffiliated with SEGA or Nintendo. The game and trademarks belong to their respective owners. This repository does not distribute the arcade ROM, a prebuilt CIA or extracted game data. See the [upstream BSD license](docs/licenses/LICENSE) and [third-party notices](docs/licenses/THIRD_PARTY.md).

## Bug reports

Include your console model, patch version and steps to reproduce the problem. For build errors, include your operating system and the last relevant error lines. Never attach ROMs, generated files or personal information.
