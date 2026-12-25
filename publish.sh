#!/bin/bash
# 公開はこれ1本：暗号化ビルド → 見せた資料を共有フォルダにPDF保存 → push
set -e; cd "$(dirname "$0")"
node build.mjs "$(cat .key)" >/dev/null
python3 hozon.py
# Air が publish_air.sh で先に push していても止まらないよう、手元の（作り直した）ファイルを正として最新に重ねる
git fetch -q && git reset -q --mixed origin/main
git add -A; git commit -qm "${1:-更新}

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>" || true
git push -q && echo pushed
