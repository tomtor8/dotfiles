# ~/.bashrc

# command cp guards against the alias cp set down below
run-hyprland() {
    local dst="$HOME/.config/noctalia/config.toml"
    local marker='# @hypr-layout-switcher$'

    if [[ -n $WAYLAND_DISPLAY || -n $DISPLAY ]]; then
        echo "run-hyprland: a graphical session is already running" >&2
        return 1
    fi

    if ! command -v start-hyprland >/dev/null; then
        echo "run-hyprland: start-hyprland not found" >&2
        return 127
    fi

    if [[ ! -f $dst ]]; then
        echo "run-hyprland: $dst not found" >&2
    elif [[ ! -r $dst || ! -w $dst ]]; then
        echo "run-hyprland: $dst is not readable and writable" >&2
    elif ! grep -qE "=\s*(true|false)\s*$marker" "$dst"; then
        echo "run-hyprland: no true/false line with the marker in $dst" >&2
    elif ! sed -i -E "/$marker/ s/=\s*(true|false)/= true/" "$dst"; then
        echo "run-hyprland: could not update $dst" >&2
    fi

    start-hyprland "$@"
}

run-umbriel() {
    local dst="$HOME/.config/noctalia/config.toml"
    local marker='# @hypr-layout-switcher$'

    if [[ -n $WAYLAND_DISPLAY || -n $DISPLAY ]]; then
        echo "run-umbriel: a graphical session is already running" >&2
        return 1
    fi

    if ! command -v start-umbriel >/dev/null; then
        echo "run-umbriel: start-umbriel not found" >&2
        return 127
    fi

    if [[ ! -f $dst ]]; then
        echo "run-umbriel: $dst not found" >&2
    elif [[ ! -r $dst || ! -w $dst ]]; then
        echo "run-umbriel: $dst is not readable and writable" >&2
    elif ! grep -qE "=\s*(true|false)\s*$marker" "$dst"; then
        echo "run-umbriel: no true/false line with the marker in $dst" >&2
    elif ! sed -i -E "/$marker/ s/=\s*(true|false)/= false/" "$dst"; then
        echo "run-umbriel: could not update $dst" >&2
    fi

    start-umbriel "$@"
}

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias lt='eza --tree --level=2 --long --icons --git'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias grep='grep --color=auto'
alias nv='nvim'

alias niri-noctalia="NIRI_CONFIG=/home/tom/.config/niri/config.kdl niri-session"
alias niri-waybar="NIRI_CONFIG=/home/tom/.config/niri_waybar/config.kdl niri-session"

alias ls="eza --group-directories-first --icons"
alias la="eza -a --group-directories-first --icons"
alias ll="eza -lhmH --group-directories-first --icons"
alias llt="eza -lhmH --tree --level=2 --group-directories-first --icons"
alias lla="eza -alhmH --group-directories-first --icons"
# sort by time modified fromt the newest
alias llm="eza -lhm --group-directories-first --icons -s=modified -r"
# sort by size from the biggest
alias lls="eza -lhm --group-directories-first --icons -s=size -r"
alias cp="cp -i"

alias templates-down='rclone sync pcloud:backup_linux/templates ~/Templates -v -i'
alias templates-up='rclone sync ~/Templates pcloud:backup_linux/templates -v -i'

# PS1='[\u@\h \W]\$ '

# eval "$(starship init bash)"

############# PROMPT ######################

parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ (\1)/'
}

set_prompt() {
    local EXIT_STATUS=$?
    # Define colors (without the \[ \] here, we'll add them in the export)
    local GREEN="\[\e[1;32m\]"
    local RED="\[\e[1;31m\]"
    local YELLOW="\[\e[33m\]"
    local PURPLE="\[\e[35m\]"
    local RESET="\[\e[0m\]"

    if [ $EXIT_STATUS -eq 0 ]; then
        local COLOR=$GREEN
    else
        local COLOR=$RED
    fi

    # Build the PS1 string
    PS1="${COLOR}\u ${YELLOW}\w${PURPLE}\$(parse_git_branch) ${RESET}\n\$ "
}

# Tell bash to run the function before every prompt
PROMPT_COMMAND=set_prompt

eval "$(zoxide init bash)"
