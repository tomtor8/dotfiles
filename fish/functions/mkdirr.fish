function mkdirr -d "Create a directory and set CWD"
    command mkdir $argv
    or return

    switch $argv[-1]
        case '-*'
            # last arg is an option, nothing to cd into
        case '*'
            cd $argv[-1]
    end
end

