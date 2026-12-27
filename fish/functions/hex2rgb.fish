function hex2rgb --description 'Convert hex color to rgb/rgba'
    argparse c/copy -- $argv
    or return

    if not string match -qr '^#?([[:xdigit:]]{2}){3,4}$' -- "$argv"
        echo "usage: hex2rgb [-c] '#rrggbb[aa]'" >&2
        return 1
    end

    set -l c 0x(string match -ar '[[:xdigit:]]{2}' -- $argv)
    set -l result

    if test (count $c) -eq 3
        set result (printf 'rgb(%d, %d, %d)' $c)
    else
        set result (printf 'rgba(%d, %d, %d, %s)' $c[1..3] (math -s3 "$c[4] / 255"))
    end

    echo $result
    if set -q _flag_copy
        wl-copy -- $result
    end
end
