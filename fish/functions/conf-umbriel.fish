function conf-umbriel --argument-names action key value
    set -f local_settings_file ~/.local/share/dotfiles/umbriel/local-settings.toml
    set -f monitor (umbriel outputs --json | jq -r '.[] | select(.focused) | .config_name')
    if test -z "$monitor"
        echo "No focused monitor found" >&2
        return 1
    end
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
        case "get scale"
            echo "Focused monitor $monitor scale: $(umbriel config get output.\"$monitor\".scale)"
        case "get blur"
            echo "Blur status: $(umbriel config get appearance.blur.enabled)"
        case "get border_width"
            echo "Border width: $(umbriel config get appearance.border_width)"
        case "get corner_radius"
            echo "Corner radius: $(umbriel config get appearance.corner_radius)"
        case "set layout"
            if not contains -- "$value" scrolling dwindle master stacking
                echo "Layout must be one of: scrolling|dwindle|master|stacking" >&2
                return 1
            end
            if not grep -qE '^\[layout\]' "$local_settings_file"
                echo "No layout mode setting in $local_settings_file" >&2
                return 1
            end
            echo "Setting layout: $value"
            sed -i -E '/^\[layout\]/,/^\[/ s/^(\s*mode\s*=\s*)"[^"]*"/\1"'$value'"/' "$local_settings_file"
        case "set gap"
            if not string match -qr '^\d+$' -- "$value"
                echo "Gap must be an integer!" >&2
                return 1
            end
            if not grep -qE '^\s*gap\s*=' "$local_settings_file"
                echo "No gap setting in $local_settings_file" >&2
                return 1
            end
            echo "Setting gap: $value"
            sed -i -E 's/^(\s*gap\s*=\s*)[0-9]+/\1'$value'/' "$local_settings_file"
        case "set scale"
            if not string match -qr '^[0-9]+(\.[0-9]+)?$' -- "$value"
                or test "$value" -lt 0.25
                or test "$value" -gt 4
                echo "Scale must be a number between 0.25 and 4.0!" >&2
                return 1
            end

            set -l range "/^\[output\.\"$monitor\"\]/,/^\[/"
            if not sed -n "$range p" "$local_settings_file" | grep -qE '^\s*scale\s*='
                echo "No scale setting for $monitor in $local_settings_file" >&2
                return 1
            end

            echo "Setting scale of $monitor: $value"
            sed -i -E "$range"' s/^(\s*scale\s*=\s*)[0-9.]+/\1'"$value"'/' "$local_settings_file"
        case "set blur"
            if not contains -- "$value" true false
                echo "Blur must be one of: true|false" >&2
                return 1
            end
            if not grep -qE 'appearance\.blur' "$local_settings_file"
                echo "No blur setting in $local_settings_file" >&2
                return 1
            end
            echo "Setting blur: $value"
            sed -i -E '/^\[appearance\.blur\]/,/^\[/ s/^(\s*enabled\s*=\s*)(true|false)/\1'$value'/' "$local_settings_file"
            # sed -i -E 's/^(\s*gap\s*=\s*)[0-9]+/\1'$value'/' "$local_settings_file"
        case "set border_width"
            if not string match -qr '^\d+$' -- "$value"
                echo "Border width must be an integer!" >&2
                return 1
            end
            if not grep -qE '^\s*border_width\s*=' "$local_settings_file"
                echo "No border width setting in $local_settings_file" >&2
                return 1
            end
            echo "Setting border width: $value"
            sed -i -E 's/^(\s*border_width\s*=\s*)[0-9]+/\1'$value'/' "$local_settings_file"
        case "set corner_radius"
            if not string match -qr '^\d+$' -- "$value"
                echo "Corner radius must be an integer!" >&2
                return 1
            end
            if not grep -qE '^\s*corner_radius\s*=' "$local_settings_file"
                echo "No corner radius setting in $local_settings_file" >&2
                return 1
            end
            echo "Setting corner radius: $value"
            sed -i -E 's/^(\s*corner_radius\s*=\s*)[0-9]+/\1'$value'/' "$local_settings_file"
        case "*"
            echo "Usage: conf-umbriel get|set layout|gap [value]" >&2
            return
    end
end
