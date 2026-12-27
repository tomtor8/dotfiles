function hex2rgb --description "Convert hex color to rgb/rgba"
    if not string match -qr '^#?([[:xdigit:]]{2}){3,4}$' -- "$argv"
        echo "usage: hex2rgb '#rrggbb[aa]'" >&2
        return 1
    end

    set -l c 0x(string match -ar '[[:xdigit:]]{2}' -- $argv)

    if test (count $c) -eq 3
        printf 'rgb(%d, %d, %d)\n' $c
    else
        printf 'rgba(%d, %d, %d, %s)\n' $c[1..3] (math -s3 "$c[4] / 255")
    end
end
