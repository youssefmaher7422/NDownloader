#!/bin/bash
set -e
cd "$(dirname "$0")"
python3 -m venv .venv
. .venv/bin/activate
pip install -U -r requirements.txt
pyinstaller --noconfirm --windowed --name NDownloader --icon app/icon.icns --add-data "app/ui:ui" --collect-all yt_dlp app/main.py
echo "Done: dist/NDownloader.app"
