#!/bin/sh
set -eu

# このスクリプトの置き場所を基準にする（repo名やclone先が変わっても動く）
CONFPATH="$(cd "$(dirname "$0")" && pwd)"

echo "* cleanup stale symlinks"
# 以前の構成で張っていて、今は使わないリンク（リンク切れのものだけ消す）
for f in ~/.config/ghostty/config; do
  if [ -L "$f" ] && [ ! -e "$f" ]; then
    rm "$f" && echo "removed $f"
  fi
done

echo "* symlink ($CONFPATH)"
mkdir -p "$HOME/.config/nvim" "$HOME/.config/mise" "$HOME/.config/ripgrep" "$HOME/.claude"

ln -sf "$CONFPATH/.gitconfig" ~/.gitconfig
ln -sf "$CONFPATH/.gitignore_global" ~/.gitignore_global
ln -sf "$CONFPATH/.tmux.conf" ~/.tmux.conf
ln -sf "$CONFPATH/.ignore" ~/.ignore
ln -sf "$CONFPATH/.zshrc" ~/.zshrc
ln -sf "$CONFPATH/.zprofile" ~/.zprofile
ln -sf "$CONFPATH/.vimrc" ~/.vimrc
ln -sf "$CONFPATH/.vimrc" ~/.config/nvim/init.vim
ln -sf "$CONFPATH/default-gems" ~/.default-gems
ln -sf "$CONFPATH/mise/config.toml" ~/.config/mise/config.toml
ln -sf "$CONFPATH/ripgrep/config" ~/.config/ripgrep/config
ln -sf "$CONFPATH/claude/settings.json" ~/.claude/settings.json
ln -sf "$CONFPATH/claude/CLAUDE.md" ~/.claude/CLAUDE.md
ln -sf "$CONFPATH/claude/statusline-command.sh" ~/.claude/statusline-command.sh
