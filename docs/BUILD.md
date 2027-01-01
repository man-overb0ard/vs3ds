# Virtua Striker (Rev A) for New Nintendo 3DS: builder

This repository does not contain the game. You provide your own copy of the ROM
and the `.cia` and data files are built on your computer.
Requires a **New** Nintendo 3DS with custom firmware.

## Requirements
- Windows 11 x64 (Intel or AMD), Linux or macOS
- Docker, with at least 8 GB of memory available to it
- An internet connection for each build
- Your own `vstriker.zip` (MAME set)

## First-time setup on Windows
1. Open PowerShell **as administrator** and run `wsl --install --no-distribution`.
   You do not need to install a Linux distribution such as Ubuntu.
2. Restart the computer.
3. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/),
   **x64** version (Docker labels it **AMD64**). It works on both **Intel and AMD** processors.
4. Open Docker Desktop and accept its terms of service. If a sign-in page
   appears, you can skip or close it: **no Docker account or login is needed**
   to build.
5. Wait for "Engine running".

Virtualization must be enabled in the BIOS (it usually already is).
Windows on ARM (Snapdragon) has not been tested.

## Build
Download `vs3ds-builder-1.3.zip` and `vs3ds-1.3-final-release.patch` from [Releases](https://github.com/man-overb0ard/vs3ds/releases/tag/v1.3). Extract the builder ZIP. The 1.3 patch includes the performance profiles and requires devkitARM GCC 16.1.0 for the optimized build.

1. Put your `vstriker.zip` in the `rom/` folder.
2. Place the cumulative patch for your version in `patches/`. Replace it when upgrading. Never stack patches.
3. Windows: double-click `build.bat`. Linux/macOS: run `bash build.sh`.

Building takes about **15–30 minutes**, depending on your computer. The first run may take longer while Docker downloads the toolchain image.

During compilation
- `gen/model2_shbin.s: Warning: end of file in comment` is harmless.
- After that line nothing is printed for a long time. This is normal.
- Keep the computer plugged in and do not let it sleep.
- Do not close the window or restart: the build would start over.
- In Task Manager, `Vmmem` using CPU means it is still working.

To check progress, open a **second** Command Prompt, run `docker ps -q`, and
replace `CONTAINER_ID` with the result:

```
docker exec CONTAINER_ID bash -c "cd /work/n3ds/out/vstriker-3ds*/ && ls obj | wc -l && wc -l files"
```

The first number is the files compiled so far, the second is the total. Large
files can keep the count unchanged for several minutes.

## Install
1. Back up your card. Copy the generated `3ds/` and `cias/` folders from `sdcard/` to the root of your SD card.
2. Install `cias/vstriker.cia` with FBI.
3. Sound requires `sdmc:/3ds/dspfirm.cdc` (dump it from the Rosalina menu).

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

## Troubleshooting
- `'docker' is not recognized`: Docker Desktop is not installed, or the window
  was opened before the installation finished. Restart and try again.
- Cannot connect to the Docker daemon: open Docker Desktop and wait for it.
- WSL errors: run `wsl --update` as administrator and restart.
- The build is killed or runs out of memory: give Docker more memory.

Do not share the generated `.cia` or `.bin` files: they are derived from the ROM.

## Credits
Based on [KClough/Sega-Model2-recomp-3ds](https://github.com/KClough/Sega-Model2-recomp-3ds)
(BSD-3-Clause). Reference: [asdfgasfhsn/reModel](https://github.com/asdfgasfhsn/reModel).
Unofficial fan project, not affiliated with SEGA or Nintendo.
