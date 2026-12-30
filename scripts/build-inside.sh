#!/usr/bin/env bash
set -euo pipefail
BASE=d241e4720495f3b72fe7a25faf8e9208091f841f
[ -f /src/rom/vstriker.zip ] || { echo "ERROR: put vstriker.zip in the rom/ folder"; exit 1; }
shopt -s nullglob
patches=(/src/patches/*.patch)
(( ${#patches[@]} == 1 )) || { echo "ERROR: keep exactly one cumulative patch in patches/"; exit 1; }
P=${patches[0]}
export PATH="$DEVKITARM/bin:$DEVKITPRO/tools/bin:$PATH"
git clone -q -c core.autocrlf=false -b n3ds https://github.com/KClough/Sega-Model2-recomp-3ds /work
cd /work
git checkout -q "$BASE"
git apply --check "$P"
git apply "$P"
python3 -c "import sys,os;sys.path.insert(0,'scripts');import setup;os.makedirs(setup.EXTERN,exist_ok=True);setup.fetch(*setup.SOFTFLOAT,'softfloat');setup.fetch(*setup.YMFM,'ymfm')"
mkdir -p roms && cp /src/rom/vstriker.zip roms/
python3 scripts/recompile.py --set vstriker --fast_inaccuracy --recomp-only
unset DEBUG
bash n3ds/build.sh vstriker 3ds "${JOBS:-2}"
ELF=$(ls n3ds/out/vstriker-3ds*/*.elf | head -1)
SD=/work/output; mkdir -p $SD/cias $SD/3ds/vstriker/vstriker
bash n3ds/cia/make_cia.sh "$ELF" $SD/cias/vstriker.cia
for f in program main_data copro_tables copro_data polygons textures sound_program samples; do
  cp build_virtuastriker/recomp/vstriker/rom_cache/$f.bin $SD/3ds/vstriker/vstriker/
done
cp -R "$SD/." /src/sdcard/
echo; echo "DONE: copy the contents of sdcard/ to the root of your SD card."
