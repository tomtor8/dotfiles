function umbriel-layout --argument-names mode
    if not contains -- "$mode" scrolling dwindle master stacking
        echo "Usage: umbriel-layout scrolling|dwindle|master|stacking" >&2
        return 1
    end

    sed -i -E '/^\[layout\]/,/^\[/ s/^([[:space:]]*mode[[:space:]]*=[[:space:]]*)"[^"]*"/\1"'$mode'"/' ~/.local/share/dotfiles/umbriel/layout.toml
end
