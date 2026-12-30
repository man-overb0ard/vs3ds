#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
mkdir -p sdcard
docker build --platform linux/amd64 -t vs3ds-builder .
docker run --rm --platform linux/amd64 -e JOBS="${JOBS:-2}" -v "$PWD:/src:ro" -v "$PWD/sdcard:/src/sdcard" vs3ds-builder bash /src/scripts/build-inside.sh
