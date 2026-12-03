@echo off
title AUTO TAP - HEARTOPIA
cd /d "%~dp0"

echo =====================================
echo   AUTO TAP HEARTOPIA by cr fauzi 08
echo =====================================

python --version
if errorlevel 1 (
    echo ERROR: Python belum terinstall.
    pause
    exit /b 1
)

echo.
echo Checking and installing dependencies...

python -m pip install --upgrade pip
if errorlevel 1 goto ERROR

python -m pip install --upgrade pyautogui opencv-python numpy keyboard watchdog pillow
if errorlevel 1 goto ERROR

echo.
echo All dependencies ready!
echo Starting Auto Tap...

python auto_tap.py

pause
exit /b 0

:ERROR
echo.
echo INSTALLATION FAILED!
echo Check your internet connection or Python installation.
pause
exit /b 1
