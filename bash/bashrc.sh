# ~/.bashrc

# command cp guards against the alias cp set down below
run-hyprland() {
    local src="$HOME/Code/dotfiles/noctalia/noctalia-for-hyprland.toml"
    local dst="$HOME/.config/noctalia/config.toml"

    diff -Z -B "$src" "$dst" >/dev/null
    case $? in
    0) ;;
    1)
        command cp "$src" "$dst" || {
            echo "run-hyprland: failed to copy noctalia config" >&2
            return 1
        }
        ;;
    *)
        echo "diff command error while comparing noctalia configs" >&2
        return 1
        ;;
    esac
    start-hyprland "$@"
}

run-umbriel() {
    local src="$HOME/Code/dotfiles/noctalia/noctalia-for-umbriel.toml"
    local dst="$HOME/.config/noctalia/config.toml"

    diff -Z -B "$src" "$dst" >/dev/null
    case $? in
    0) ;;
    1)
        command cp "$src" "$dst" || {
            echo "run-umbriel: failed to copy noctalia config" >&2
            return 1
        }
        ;;
    *)
        echo "diff command error while comparing noctalia configs" >&2
        return 1
        ;;
    esac
    start-umbriel "$@"
}

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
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

alias dotfiles-down='rclone sync pcloud:backup_linux/dotfiles ~/Code/dotfiles -v -i'
alias dotfiles-up='rclone sync ~/Code/dotfiles pcloud:backup_linux/dotfiles -v -i'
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
