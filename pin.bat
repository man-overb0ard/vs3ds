@echo off
cd /d "%~dp0"
docker pull --platform linux/amd64 devkitpro/devkitarm:latest || goto fail
for /f "delims=" %%i in ('docker inspect --format "{{index .RepoDigests 0}}" devkitpro/devkitarm:latest') do set IMG=%%i
if "%IMG%"=="" goto fail
docker run --rm --platform linux/amd64 %IMG% /opt/devkitpro/devkitARM/bin/arm-none-eabi-g++ -dumpfullversion | findstr /b /c:"16.1.0" >nul || goto wrong
powershell -NoProfile -Command "$l=Get-Content Dockerfile; $l[0]='FROM --platform=linux/amd64 %IMG%'; Set-Content -Encoding ascii Dockerfile $l" || goto fail
echo Pinned: %IMG%
pause
exit /b 0
:wrong
echo The current image does not have GCC 16.1.0. The Dockerfile was not changed.
pause
exit /b 1
:fail
echo Failed. Is Docker Desktop running?
pause
exit /b 1
