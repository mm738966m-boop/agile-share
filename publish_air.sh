#!/bin/bash
# Air から公開するとき用。共有の .git（iCloud）には触らず、毎回まっさらな複製を作って push する。
# 使い方: ./publish_air.sh "コミットの説明"
set -e; cd "$(dirname "$0")"
HERE="$PWD"
TMP="$(mktemp -d)"
git clone -q https://github.com/mm738966m-boop/agile-share.git "$TMP/r"
cp build.mjs .key .key_teikei "$TMP/r/" && cp -R src "$TMP/r/"
cd "$TMP/r"
node build.mjs "$(cat .key)" >/dev/null
git add -A -- . ':!build.mjs' ':!src' ':!.key' ':!.key_teikei'
git commit -qm "${1:-更新}

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>" || { echo "変更なし"; exit 0; }
git push -q && echo "pushed $(git log -1 --format=%h)"
rm -rf "$TMP"
