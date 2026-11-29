export PATH="$HOME/.local/bin:$PATH"

# ツールは mise で管理する（mise/config.toml）
eval "$(mise activate zsh)"
command -v git-wt >/dev/null && eval "$(git wt --init zsh)"
command -v direnv >/dev/null && eval "$(direnv hook zsh)"

stty eof undef

autoload -Uz compinit; compinit -i
zstyle ':completion:*:default' menu select=1

# prompt: カレントディレクトリと git ブランチだけ
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:git:*' formats ' %F{cyan}%b%f'
add-zsh-hook precmd vcs_info
setopt prompt_subst
PROMPT='%F{blue}%~%f${vcs_info_msg_0_}
%(?.%F{magenta}.%F{yellow})❯%f '

setopt rm_star_wait auto_pushd pushd_ignore_dups

HISTFILE=${HOME}/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000
setopt hist_ignore_dups hist_ignore_all_dups hist_ignore_space extended_history share_history

WORDCHARS="*?_-.[]~=&!#$%^(){}<>"
bindkey -e

#
# export
#
export EDITOR=nvim
export VISUAL=nvim
export PAGER=less
export LESS='--hilite-search -i -M --RAW-CONTROL-CHARS --no-init --shift 4 --quit-if-one-screen'
export LESSCHARSET=utf-8
export FZF_DEFAULT_OPTS="--reverse"
export GHQ_ROOT=~/git
export RIPGREP_CONFIG_PATH=$HOME/.config/ripgrep/config

# cdr
autoload -Uz chpwd_recent_dirs cdr
add-zsh-hook chpwd chpwd_recent_dirs
zstyle ':chpwd:*' recent-dirs-max 500
zstyle ':chpwd:*' recent-dirs-file "$HOME/.cache/shell/chpwd-recent-dirs"

#
# alias
#
alias la='ls -laG'
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gds='git diff --staged'
alias gpl='git pull'
alias gps='git push'
alias vim='nvim'
alias c='claude'
alias t='tmux'

#
# function / keybind（fzf に統一）
#
gcom() {
  if git show-ref --quiet refs/heads/main; then git switch main; else git switch master; fi
}

gco() {
  local branch
  branch=$(git branch --all | grep -v HEAD | fzf | sed "s/.* //" | sed "s#remotes/[^/]*/##") &&
  git switch "$branch"
}

wt() {
  git wt "$(git wt | tail -n +2 | fzf | awk '{print $(NF-1)}')"
}

fzf-ghq() {
  local dir=$(ghq list | fzf --query="$LBUFFER")
  if [ -n "$dir" ]; then
    BUFFER="cd $(ghq root)/${dir}"
    zle accept-line
  fi
  zle reset-prompt
}
zle -N fzf-ghq
bindkey '^G' fzf-ghq

fzf-history() {
  BUFFER=$(history -n -r 1 | fzf --no-sort +m --query "$LBUFFER" --prompt="History > ")
  CURSOR=$#BUFFER
  zle reset-prompt
}
zle -N fzf-history
bindkey '^R' fzf-history

fzf-cdr() {
  local dir=$(cdr -l | awk '{ print $2 }' | fzf)
  if [ -n "$dir" ]; then
    BUFFER="cd ${dir}"
    zle accept-line
  fi
  zle reset-prompt
}
zle -N fzf-cdr
bindkey '^Y' fzf-cdr

autoload -U edit-command-line
zle -N edit-command-line
bindkey '^O' edit-command-line

# マシン固有の設定（PATH 追加など）は ~/.zshrc.local に書く
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
