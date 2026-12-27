function rgb2hex --description "Convert rgb/rgba color to hex"

    argparse c/copy -- $argv
    or return

    set -l n (string match -ar '\d*\.?\d+' -- "$argv")

    if not contains -- (count $n) 3 4
        begin
            echo "usage: rgb2hex [-c] 'rgb(r, g, b)' | 'rgba(r, g, b, a)'"
            echo "Spaces after commas are optional"
        end >&2
        return 1
    end

    for v in $n[1..3]
        if test $v -gt 255
            echo "rgb2hex: color value out of range: $v" >&2
            return 1
        end
    end

    # if fourth value exists
    if set -q n[4]
        if test $n[4] -gt 1
            echo "rgb2hex: alpha must be between 0 and 1" >&2
            return 1
        end
        set n[4] (math "round($n[4] * 255)")
    end

    set -l result (printf '#'; printf '%02x' $n)

    echo $result
    if set -q _flag_copy
        wl-copy -- $result
    end
end
