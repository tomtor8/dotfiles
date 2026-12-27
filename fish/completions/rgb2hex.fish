complete -c rgb2hex -f
complete -c rgb2hex -s c -l copy -d 'Copy result to clipboard'
complete -c rgb2hex -n 'not string match -qv -- "-*" (commandline -opc)[2..]' -d 'Clipboard color' \
    -a '(wl-paste -n 2>/dev/null | string match -r \'^rgba?\([\d., ]+\)$\')'
