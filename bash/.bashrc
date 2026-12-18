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

[[ -f ~/.config/bash/prompt.sh ]] && source ~/.config/bash/prompt.sh

update() {
    echo "=== 1/3: Updating Fedora DNF packages ==="
    sudo dnf upgrade --refresh

    if command -v flatpak >/dev/null 2>&1 && [ -n "$(flatpak list 2>/dev/null)" ]; then
        echo -e "\n=== 2/3: Updating Flatpak apps & runtimes ==="
        flatpak update
    fi

    if command -v fwupdmgr >/dev/null 2>&1; then
        echo -e "\n=== 3/3: Checking hardware firmware (LVFS) ==="
        fwupdmgr refresh && fwupdmgr update
    fi
}

export EDITOR="nvim"
export TERMINAL="kitty"
export FZF_DEFAULT_OPTS='
	--multi
	--prompt="ƒ: " --pointer="➜" --marker="+"
	--layout=reverse --height=40% --border
	--color=fg:#ebdbb2,bg:#282828
	--color=fg+:#b8bb26,bg+:#282828
	--color=hl:#fe8019,hl+:#fe8019
	--color=info:#bdae93,header:#ebdbb2
	--color=prompt:#bdae93,pointer:#bdae93
	--color=marker:#fabd2f,spinner:#d3869b'

alias vim='nvim'
alias vi='nvim'
alias cl='clear'
alias ls='eza -a --icons --group-directories-first'
alias ll='eza -al --icons --git --group-directories-first --time-style="+%d-%b-%y %H:%M"'
alias lll='eza -alg --icons --group-directories-first --time-style="+%d-%b-%y %H:%M"'

set -o vi

test -s ~/.alias && . ~/.alias || true
export _ZO_DOCTOR=0
eval "$(zoxide init bash)"
