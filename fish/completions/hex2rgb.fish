complete -c hex2rgb -f
complete -c hex2rgb -s c -l copy -d 'Copy result to clipboard'
complete -c hex2rgb -n 'not string match -qv -- "-*" (commandline -opc)[2..]' -d 'Clipboard color' \
    -a '(wl-paste -n 2>/dev/null | string match -r \'^#?(?:[[:xdigit:]]{2}){3,4}$\')'
