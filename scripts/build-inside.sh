#!/usr/bin/env bash
set -euo pipefail
BASE=d241e4720495f3b72fe7a25faf8e9208091f841f
[ -f /src/rom/vstriker.zip ] || { echo "ERROR: put vstriker.zip in the rom/ folder"; exit 1; }
P=$(ls /src/patches/*.patch 2>/dev/null) || { echo "ERROR: no patch found in patches/"; exit 1; }
[ "$(echo "$P" | wc -l)" = 1 ] || { echo "ERROR: keep only one patch (the cumulative one) in patches/"; exit 1; }
export PATH="$DEVKITARM/bin:$DEVKITPRO/tools/bin:$PATH"
V=$(arm-none-eabi-g++ -dumpfullversion)
[ "$V" = 16.1.0 ] || { echo "ERROR: this release needs devkitARM GCC 16.1.0, the Docker image has $V. Download the latest builder from GitHub."; exit 1; }
rm -rf /work && git clone -q -c core.autocrlf=false -b n3ds https://github.com/KClough/Sega-Model2-recomp-3ds /work
cd /work && git checkout -q $BASE && git apply "$P"
python3 -c "import sys,os;sys.path.insert(0,'scripts');import setup;os.makedirs(setup.EXTERN,exist_ok=True);setup.fetch(*setup.SOFTFLOAT,'softfloat');setup.fetch(*setup.YMFM,'ymfm')"
mkdir -p roms && cp /src/rom/vstriker.zip roms/
python3 scripts/recompile.py --set vstriker --fast_inaccuracy --recomp-only
bash n3ds/build.sh vstriker 3ds "${JOBS:-2}"
ELF=$(ls n3ds/out/vstriker-3ds*/*.elf | head -1)
SD=/src/sdcard; rm -rf $SD; mkdir -p $SD/cias $SD/3ds/vstriker/vstriker
bash n3ds/cia/make_cia.sh "$ELF" $SD/cias/vstriker.cia
for f in program main_data copro_tables copro_data polygons textures sound_program samples; do
  cp build_virtuastriker/recomp/vstriker/rom_cache/$f.bin $SD/3ds/vstriker/vstriker/
done
echo; echo "DONE: copy the contents of sdcard/ to the root of your SD card."
