#!/bin/zsh
# 사용: render.sh <에피소드 폴더>   →  <폴더>/out/01.png ~ 08.png (1080×1350)
set -e
EP_DIR="$(cd "$1" && pwd)"
TPL="$(cd "$(dirname "$0")" && pwd)/card.html"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
mkdir -p "$EP_DIR/out"
for n in 1 2 3 4 5 6 7 8; do
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --force-device-scale-factor=1 --window-size=1080,1350 --virtual-time-budget=4000 \
    --screenshot="$EP_DIR/out/0$n.png" "file://$TPL?ep=$EP_DIR/episode.js&n=$n" >/dev/null 2>&1
done
echo "done: $EP_DIR/out"
