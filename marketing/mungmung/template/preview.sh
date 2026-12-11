#!/bin/zsh
# 사용: preview.sh <에피소드 폴더>  → <폴더>/out/preview.png (8장 한눈에)
EP_DIR="$(cd "$1" && pwd)"; TPL="$(cd "$(dirname "$0")" && pwd)/card.html"; mkdir -p "$EP_DIR/out"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
  --force-device-scale-factor=1 --window-size=1206,762 --virtual-time-budget=5000 \
  --screenshot="$EP_DIR/out/preview.png" "file://$TPL?ep=$EP_DIR/episode.js" >/dev/null 2>&1
echo "$EP_DIR/out/preview.png"
