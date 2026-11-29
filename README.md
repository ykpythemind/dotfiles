# dotfiles

AI（Claude アプリ / Claude Code）中心の作業向けに最小限にした設定。

- CLI ツールは [mise](https://mise.jdx.dev/) で管理する（`mise/config.toml`）
- Homebrew は mise で入れにくいものだけ（`Brewfile`）
- 使っている MCP・コネクタ・プラグインは `claude/MCP.md` にまとめる

## Setup

```sh
git clone git@github.com:ykpythemind/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew bundle

# symlink と mise install
sh ./init.sh
```

clone 先や repo 名が変わっても動くように、パスはスクリプトの場所から決めている。

### zsh をログインシェルにする

```sh
echo "$(brew --prefix)/bin/zsh" | sudo tee -a /etc/shells
chsh -s "$(brew --prefix)/bin/zsh"
```

マシン固有の設定（PATH 追加など）は `~/.zshrc.local` に書く。
