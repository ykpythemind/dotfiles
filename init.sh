#!/bin/sh
set -eu

cd "$(dirname "$0")"

sh ./symlink.sh

mkdir -p ~/.vim/undo ~/.cache/shell

echo "* mise"
if ! command -v mise >/dev/null; then
  echo "mise not found. run 'brew bundle' first."
  exit 1
fi
mise install || echo "warning: mise install で失敗したツールがあります。'mise install' を再実行して確認してください。"

echo "* git-gone"
mkdir -p ~/.local/bin
curl -fsL https://raw.githubusercontent.com/ykpythemind/git-gone/master/git-gone -o ~/.local/bin/git-gone &&
  chmod +x ~/.local/bin/git-gone || echo "warning: git-gone のインストールに失敗しました"

echo "* gh"
mise exec -- gh alias set --clobber --shell prcreate 'gh pr view -w || gh pr create -w' || true
mise exec -- gh extension install seachicken/gh-poi || true
