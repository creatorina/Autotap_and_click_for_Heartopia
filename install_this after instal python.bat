@echo off
echo Installing required libraries...

python -m pip install --upgrade pip
python -m pip install pyautogui opencv-python numpy keyboard watchdog pillow

echo.
echo Semua dependency sudah terinstall!
pause
