# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

### History ###
HISTSIZE=5000
HISTFILESIZE=$HISTSIZE
HISTFILE=~/.bash_history
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend
PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"

### System Bash Completions
if [[ -r /usr/share/bash-completion/bash_completion ]]; then
  source /usr/share/bash-completion/bash_completion
fi

### Alias ###
alias ls='ls --color=auto'
alias vim='nvim'
# xbps QoL
alias xi='sudo xbps-install'
alias xq='xbps-query'
# dwm QoL
alias cdwm="nvim ~/.suckless/dwm/config.h"
alias mdwm="cd ~/.suckless/dwm; sudo make clean install; cd -"

### fzf hook ###
command -v fzf &>/dev/null && eval "$(fzf --bash)"

### Colored manpages ###
export LESS_TERMCAP_mb=$'\e[1;31m'
export LESS_TERMCAP_md=$'\e[1;31m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[1;33;44m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[4;1;32m'
export LESS_TERMCAP_mr=$'\e[7m'
export LESS_TERMCAP_mh=$'\e[2m'
export LESS_TERMCAP_ZN=$'\e[74m'
export LESS_TERMCAP_ZV=$'\e[75m'
export LESS_TERMCAP_ZO=$'\e[73m'
export LESS_TERMCAP_ZW=$'\e[75m'
export MANPAGER='less'

### ssh keys ###
if ! pgrep -u "$USER" ssh-agent > /dev/null; then
  ssh-agent -t 1h > "$HOME/.ssh/ssh-agent.env"
fi

if [[ ! "$SSH_AUTH_SOCK" ]]; then
  source "$HOME/.ssh/ssh-agent.env" > /dev/null
fi

### Prompt ###
if [[ -r /usr/share/git/git-prompt.sh ]]; then 
  source /usr/share/git/git-prompt.sh
  export GIT_PS1_SHOWDIRTYSTATE1
fi

GREEN="\[\033[0;32m\]"
BLUE="\[\033[0;34m\]"
RED="\[\033[0;33m\]"
RESET="\[\033[0m\]"

#PS1='[\u@\h \W]\$ '
PS1="[${GREEN}\u@\h \W${RESET}${YELLOW}]\$(type -t __git_ps1 &>/dev/null && __git_ps1 ' (s)')${RESET}\$ "


# BEGIN opam configuration
# This is useful if you're using opam as it adds:
#   - the correct directories to the PATH
#   - auto-completion for the opam binary
# This section can be safely removed at any time if needed.
test -r '/home/james/.opam/opam-init/init.sh' && . '/home/james/.opam/opam-init/init.sh' > /dev/null 2> /dev/null || true
# END opam configuration
