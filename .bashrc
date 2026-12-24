#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

export PATH="$HOME/.local/bin:$PATH:$HOME/.local/share/go/bin"
export DOTNET_ROOT="$HOME/.dotnet"
export PATH="$DOTNET_ROOT:$DOTNET_ROOT/tools:$PATH"
# Lets OpenSSL clients trust the ASP.NET Core dev certificate (dotnet dev-certs https --trust)
export SSL_CERT_DIR="$HOME/.aspnet/dev-certs/trust:/etc/ssl/certs"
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
command -v fzf >/dev/null && eval "$(fzf --bash)"
