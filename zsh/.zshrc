export EDITOR="${EDITOR:-nvim}"
export VISUAL="${VISUAL:-$EDITOR}"

HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt append_history hist_ignore_dups hist_ignore_space

autoload -Uz compinit
compinit -D
zstyle ':completion:*' menu select

bindkey -v
KEYTIMEOUT=10
bindkey -M viins '^R' history-incremental-search-backward

PROMPT='%F{cyan}%~%f %(?..%F{red}[%?]%f )%# '
