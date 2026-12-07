# Editor defaults
if [[ -z ${EDITOR:-} ]]; then
    if (( $+commands[nvim] )); then
        EDITOR=nvim
    elif (( $+commands[vi] )); then
        EDITOR=vi
    fi
fi

if [[ -n ${EDITOR:-} ]]; then
    export EDITOR
    export VISUAL="${VISUAL:-$EDITOR}"
fi

# History
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt share_history hist_ignore_dups hist_find_no_dups hist_ignore_space
setopt hist_verify

# Completion
autoload -Uz compinit
zmodload zsh/complist

_zsh_completion_cache=${XDG_CACHE_HOME:-$HOME/.cache}/zsh
if [[ -d $_zsh_completion_cache ]] || mkdir -p -- "$_zsh_completion_cache"; then
    compinit -d "$_zsh_completion_cache/zcompdump-$ZSH_VERSION"
else
    compinit -D
fi
unset _zsh_completion_cache

zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{cyan}%d%f'
zstyle ':completion:*' matcher-list '' 'm:{a-zA-Z}={A-Za-z}'

# Command-line editing
setopt interactive_comments
bindkey -e

if zmodload zsh/terminfo; then
    [[ -n ${terminfo[kLFT5]} ]] && bindkey "${terminfo[kLFT5]}" backward-word
    [[ -n ${terminfo[kRIT5]} ]] && bindkey "${terminfo[kRIT5]}" forward-word
fi

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Directory navigation
setopt auto_pushd pushd_ignore_dups pushd_silent
DIRSTACKSIZE=20
autoload -Uz zmv

# Shortcuts
(( $+commands[nvim] )) && alias v='nvim'
alias ..='cd ..'
alias gst='git status --short --branch'
alias gd='git diff'
alias gl='git log --oneline --decorate --graph -15'

if (( $+commands[eza] )); then
    alias ll='eza -lah --icons=auto --group-directories-first --git'
    alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
else
    alias ll='ls -lah'
fi

function mkcd {
    if (( $# != 1 )) || [[ -z $1 ]]; then
        print -u2 -- 'Usage: mkcd DIRECTORY'
        return 2
    fi

    local directory=$1
    [[ $directory == /* ]] || directory=./$directory
    # Match mkdir's physical resolution of symlinks and parent components.
    command mkdir -p -- "$directory" && builtin cd -P -- "$directory"
}

# Prompt
autoload -Uz add-zsh-hook vcs_info
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats '(%b)'
zstyle ':vcs_info:git:*' actionformats '(%b|%a)'

function _update_git_prompt {
    vcs_info
    # A prompt variable inserts branch names without interpreting prompt escapes.
    psvar[1]=${vcs_info_msg_0_}
}
add-zsh-hook precmd _update_git_prompt

PROMPT='%F{cyan}%~%f %(1V.%F{blue}%1v%f .)%(?..%F{red}[%?]%f )%# '

# Optional line editor feedback from the system packages.
if [[ -r /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    ZSH_AUTOSUGGEST_STRATEGY=(history)
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'
    source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# Keep syntax highlighting after the other line editor setup.
if [[ -r /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]]; then
    ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)
    source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi
