@echo off
echo Downloading Python 3.13...

curl -L -o python-installer.exe https://www.python.org/ftp/python/3.13.0/python-3.13.0-amd64.exe

echo Installing Python...

python-installer.exe /quiet InstallAllUsers=1 PrependPath=1 Include_test=0

echo Cleaning up...
del python-installer.exe

echo Done! Checking version...
python --version

pause
