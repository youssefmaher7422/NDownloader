@echo off
cd /d "%~dp0"
python -m pip install -U -r requirements.txt || goto :fail
python -m PyInstaller --noconfirm --onefile --noconsole --name NDownloader --icon app\icon.ico --add-data "app\ui;ui" --collect-all yt_dlp app\main.py || goto :fail
echo Done: dist\NDownloader.exe
pause
exit /b 0
:fail
echo Build failed. Check the messages above.
pause
exit /b 1
