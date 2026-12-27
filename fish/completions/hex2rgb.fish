complete -c hex2rgb -f
complete -c hex2rgb -n __fish_is_first_arg -d 'Clipboard color' \
    -a '(wl-paste -n 2>/dev/null | string match -r \'^#?(?:[[:xdigit:]]{2}){3,4}$\')'
