function conf-umbriel --argument-names action key value
    set -f local_settings_file ~/.local/share/dotfiles/umbriel/layout.toml
    test -e $local_settings_file
    or begin
        echo "Local umbriel settings file doesn't exist!"
        return 1
    end
    switch "$action $key"
        case "get layout"
            echo "Active global layout: $(umbriel config get layout.mode)"
            echo "Focused workspace layout: $(umbriel workspaces --json | jq -r '.[] | select(.focused) | .layout')"
        case "get gap"
            echo "Current gap: $(umbriel config get layout.gap)"
        case "set layout"
            if not contains -- "$value" scrolling dwindle master stacking
                echo "Layout must be one of: scrolling|dwindle|master|stacking" >&2
                return 1
            end
            echo "Setting layout: $value"
            sed -i -E '/^\[layout\]/,/^\[/ s/^(\s*mode\s*=\s*)"[^"]*"/\1"'$value'"/' \
                "$local_settings_file"
        case "set gap"
            if not string match -qr '^\d+$' -- "$value"
                echo "Gap must be an integer!" >&2
                return 1
            end
            echo "Setting gap: $value"
            sed -i -E '/^\[layout\]/,/^\[/ s/^(\s*gap\s*=\s*)[0-9]+/\1'$value'/' \
                "$local_settings_file"
        case "*"
            echo "Usage: conf-umbriel get|set layout|gap [value]" >&2
            return
    end
end
