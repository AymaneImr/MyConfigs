function __zj_session_name --description "Session name: git root folder, else current folder, else 'archon'"
    set -l dir (git rev-parse --show-toplevel 2>/dev/null)
    test -n "$dir"; or set dir $PWD

    set -l name (path basename -- $dir)
    if test -z "$name"; or test "$name" = "/"
        set name archon
    end

    echo $name
end
