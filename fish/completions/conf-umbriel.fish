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

complete -c conf-umbriel -e # erase all
complete -c conf-umbriel -f # no file completion
# -n condition that has zero exit status
complete -c conf-umbriel -n __conf_typed -a "get set"
complete -c conf-umbriel -n "__conf_typed get; or __conf_typed set" -a "layout gap"
complete -c conf-umbriel -n "__conf_typed set layout" -a "dwindle master scrolling stacking"
complete -c conf-umbriel -n "__conf_typed set gap" -a "(seq 0 20)"
