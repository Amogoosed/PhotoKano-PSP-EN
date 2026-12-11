@echo off
setlocal
title PhotoKano English Patch
cd /d "%~dp0"

set "PATCH=PhotoKano_EN.xdelta"
set "SRC_MD5=509e9c41a915cb220de249852974f810"
set "OUT_MD5=4f63d8491f3c911e3c7f74f17b6fad0e"

echo ============================================
echo   PhotoKano (PSP) - English Patch
echo ============================================
echo.

if "%~1"=="" goto :no_arg
if not exist "%~1" goto :no_file
if not exist "xdelta3.exe" goto :no_xdelta
if not exist "%PATCH%" goto :no_patch

set "SRC=%~f1"
set "OUT=%~dp1PhotoKano_EN.iso"

if not exist "%OUT%" goto :check
echo PhotoKano_EN.iso already exists next to your ISO:
echo   "%OUT%"
choice /c YN /m "Overwrite it"
if errorlevel 2 goto :fail

:check
echo Checking your ISO, this takes a moment...
call :md5 "%SRC%" SRCSUM
if /i not "%SRCSUM%"=="%SRC_MD5%" goto :bad_src
echo Original ISO OK.
echo.

echo Patching...
xdelta3.exe -d -f -s "%SRC%" "%PATCH%" "%OUT%"
if errorlevel 1 goto :patch_failed

echo Checking the patched ISO...
call :md5 "%OUT%" OUTSUM
if /i not "%OUTSUM%"=="%OUT_MD5%" goto :bad_out

echo.
echo Done! Your English ISO is here:
echo   "%OUT%"
echo.
pause
exit /b 0

:no_arg
echo Drag your original Japanese PhotoKano .iso file
echo onto patch.bat to apply the patch.
goto :fail

:no_file
echo Can't find the file you dropped:
echo   "%~1"
goto :fail

:no_xdelta
echo xdelta3.exe is missing. Keep it in the same folder as patch.bat.
goto :fail

:no_patch
echo %PATCH% is missing. Keep it in the same folder as patch.bat.
goto :fail

:bad_src
echo.
echo This ISO doesn't match the expected original dump.
echo   Expected MD5: %SRC_MD5%
echo   Your ISO MD5: %SRCSUM%
echo Use an untouched dump of PhotoKano [Japan, ULJS00378] as a plain .iso.
goto :fail

:patch_failed
echo.
echo Patching failed.
if exist "%OUT%" del "%OUT%"
goto :fail

:bad_out
echo.
echo The patched ISO doesn't have the expected MD5.
echo   Expected: %OUT_MD5%
echo   Got:      %OUTSUM%
goto :fail

:fail
echo.
pause
exit /b 1

:md5
set "H="
for /f "delims=" %%X in ('certutil -hashfile "%~1" MD5 ^| find /v ":"') do set "H=%%X"
set "H=%H: =%"
set "%~2=%H%"
exit /b 0
