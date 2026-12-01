#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export PATH="$HOME/.local/bin:$PATH:$HOME/.local/share/go/bin"
export EDITOR=vim
export VISUAL=vim
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"

# History
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend checkwinsize

alias ls='ls --color=auto'
alias ll='ls -lh --group-directories-first'
alias la='ls -lAh --group-directories-first'
alias grep='grep --color=auto'

# Dotfiles: bare repo in ~/.dotfiles, work tree is $HOME
alias dot='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Full system update: repos + AUR (shows Arch news first), then leftover .pacnew files
update() {
    paru -Syu "$@" || return
    local pacnew; pacnew=$(pacdiff -o)
    [[ -n $pacnew ]] && printf "\nConfig files to merge (run: sudo DIFFPROG=\"vim -d\" pacdiff):\n%s\n" "$pacnew"
    mise upgrade --quiet
}

command -v mise >/dev/null && eval "$(mise activate bash)"
command -v starship >/dev/null && eval "$(starship init bash)"
