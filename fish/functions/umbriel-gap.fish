function umbriel-gap --argument-names gap
    if not string match -qr '^[0-9]+$' -- "$gap"
        echo "Usage: umbriel-gap <pixels>" >&2
        return 1
    end

    sed -i -E '/^\[layout\]/,/^\[/ s/^([[:space:]]*gap[[:space:]]*=[[:space:]]*)[0-9]+/\1'$gap'/' ~/.local/share/dotfiles/umbriel/layout.toml
end
