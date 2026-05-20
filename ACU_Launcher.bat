@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

set backup=profile.backup
set profile=profile
set game=ACU.exe

echo.
echo Searching for valid save (ignoring 3KB junk)...

REM Find latest file bigger than 10KB
for /f "delims=" %%i in ('dir "%backup%" /b /o-d') do (
    for %%a in ("%backup%\%%i") do (
        if %%~za GTR 10000 (
            set latest=%%i
            goto found
        )
    )
)

:found
if not defined latest (
    echo ERROR: No valid save found!
    pause
    exit
)

echo Using save: %latest%

REM Delete old profile completely
echo Resetting profile...
rmdir /s /q "%profile%"
mkdir "%profile%"

REM Extract selected save
echo Extracting save...
powershell -command "Expand-Archive -Force '%backup%\%latest%' '%profile%'"

echo Done!

REM Launch game
start "" "%game%"

exit