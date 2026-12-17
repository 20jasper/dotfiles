# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Dev boxes get the extra mise tier; servers stay baseline-only.
if [ -f "$HOME/.config/mise/config.dev.toml" ]; then
  export MISE_ENV=dev
fi
command -v mise &>/dev/null && eval "$(mise activate bash)"

export EDITOR=vim
export VISUAL=vim
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"

set -o vi

# history
shopt -s histappend
HISTCONTROL=ignoreboth
HISTSIZE=100000
HISTFILESIZE=200000

source "$HOME/.bash_prompt"
command -v fzf &>/dev/null && eval "$(fzf --bash)"

# Non-interactive shells (agents, scripts) reuse zoxide's functions without its
# prompt hook, so its doctor warns on every `cd`. The warning is noise there.
export _ZO_DOCTOR=0
command -v zoxide &>/dev/null && eval "$(zoxide init bash --cmd cd)"
