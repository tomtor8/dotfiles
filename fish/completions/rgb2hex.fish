complete -c rgb2hex -f
complete -c rgb2hex -n __fish_is_first_arg -d 'Clipboard color' \
    -a '(wl-paste -n 2>/dev/null | string match -r \'^rgba?\([\d., ]+\)$\')'
