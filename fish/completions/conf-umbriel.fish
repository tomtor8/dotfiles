# -x require parameter and don't use file completion
# -d description
# -a arguments (list of strings or a result of a command substitution)
# __ hides the function name from completions
# the functions is fired on pressing Tab
function __conf_typed
    set -l words (commandline -pcx)
    set -e words[1] # erase the first command ie conf-umbriel
    test "$words" = "$argv"
end
set -l monitor (umbriel outputs --json | jq -r '.[] | select(.focused) | .config_name')
or return 1
set -l scale (umbriel config get "output.\"$monitor\".scale")
# set -l scale (umbriel outputs --json | jq -r '.[] | select(.focused) | .scale')
or set scale unknown

set -l gap (umbriel config get layout.gap)
or set gap unknown

set -l blur (umbriel config get appearance.blur.enabled)
or set blur unknown

set -l layout (umbriel config get layout.mode)
or set layout unknown

set -l border_width (umbriel config get appearance.border_width)
or set border_width unknown

set -l corner_radius (umbriel config get appearance.corner_radius)
or set corner_radius unknown

complete -c conf-umbriel -e # erase all
complete -c conf-umbriel -f # no file completion
# -n condition that has zero exit status
complete -c conf-umbriel -n __conf_typed -a get -d "Get a config property"
complete -c conf-umbriel -n __conf_typed -a set -d "Set a config property"
# complete -c conf-umbriel -n "__conf_typed get; or __conf_typed set" -a "layout gap border_width corner_radius blur scale"
complete -c conf-umbriel -n '__conf_typed get' -a layout -d 'Show current layout'
complete -c conf-umbriel -n '__conf_typed set' -a layout -d "current: $layout"
complete -c conf-umbriel -n '__conf_typed get' -a gap -d 'Show current gap'
complete -c conf-umbriel -n '__conf_typed set' -a gap -d "current: $gap"
complete -c conf-umbriel -n '__conf_typed get' -a border_width -d 'Show current border width'
complete -c conf-umbriel -n '__conf_typed set' -a border_width -d "current: $border_width"
complete -c conf-umbriel -n '__conf_typed get' -a corner_radius -d 'Show current corner radius'
complete -c conf-umbriel -n '__conf_typed set' -a corner_radius -d "current: $corner_radius"
complete -c conf-umbriel -n '__conf_typed get' -a scale -d 'Show current output scale'
complete -c conf-umbriel -n '__conf_typed set' -a scale -d "$(string shorten --max 15 $monitor): current $scale"
complete -c conf-umbriel -n '__conf_typed get' -a blur -d 'Show blur status'
complete -c conf-umbriel -n '__conf_typed set' -a blur -d "current: $blur"
complete -c conf-umbriel -n "__conf_typed set layout" -a "dwindle master scrolling stacking"
complete -c conf-umbriel -n "__conf_typed set gap" -a "(seq 0 20)"
complete -c conf-umbriel -n "__conf_typed set border_width" -a "(seq 0 6)"
complete -c conf-umbriel -n "__conf_typed set corner_radius" -a "(seq 0 20)"
complete -c conf-umbriel -n "__conf_typed set blur" -a "true false"
# complete -c conf-umbriel -n "__conf_typed set scale" -a "(seq 1.0 0.1 2.0)" -d "Scale: min 0.25, max 4.0"
# complete -c conf-umbriel -n "__conf_typed set scale" -d "Scale: min 0.25, max 4.0"
