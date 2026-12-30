@echo off
cd /d "%~dp0"
if not exist sdcard mkdir sdcard
docker build --platform linux/amd64 -t vs3ds-builder . || goto erro
docker run --rm --platform linux/amd64 -v "%cd%:/src:ro" -v "%cd%/sdcard:/src/sdcard" vs3ds-builder bash /src/scripts/build-inside.sh || goto erro
pause
exit /b 0
:erro
echo Build failed. See the messages above.
pause
exit /b 1
