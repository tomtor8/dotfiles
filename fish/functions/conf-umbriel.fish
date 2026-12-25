function conf-umbriel --argument-names action key value
    switch "$action $key"
        case "get layout"
            # umbriel command to get layout
        case "get gap"
            # umbriel command to get gap
        case "set layout"
            if not contains -- "$value" scrolling dwindle master stacking
                echo "Layout must be one of: scrolling|dwindle|master|stacking" >&2
                return 1
            end
            # umbriel or shell command to set layout
        case "set gap"
            # check if integer
            if not string match -qr '^\d+$' -- "$value"
                echo "Gap must be an integer!" >&2
                return 1
            end
            # umbriel or shell command to set gap
        case "*"
            echo "Usage: conf-umbriel get|set layout|gap [value]" >&2
            return
    end
    if not contains -- "$mode" scrolling dwindle master stacking
        echo "Usage: umbriel-layout scrolling|dwindle|master|stacking" >&2
        return 1
    end

    sed -i -E '/^\[layout\]/,/^\[/ s/^([[:space:]]*mode[[:space:]]*=[[:space:]]*)"[^"]*"/\1"'$mode'"/' ~/.local/share/dotfiles/umbriel/layout.toml
end
