#!/bin/zsh
# 사용: qa.sh <에피소드 폴더>  → 넘침·본문 폭 문제를 출력 (문제 없으면 OK)
EP_DIR="$(cd "$1" && pwd)"; TPL="$(cd "$(dirname "$0")" && pwd)/card.html"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --allow-file-access-from-files \
  --window-size=1300,900 --virtual-time-budget=5000 --dump-dom "file://$TPL?ep=$EP_DIR/episode.js&qa=1" 2>/dev/null \
  | awk "/<pre id=\"qa\">/{f=1} f{print} /<\/pre>/{if(f)exit}" | sed -e "s/<[^>]*>//g" -e "s/&gt;/>/g"
