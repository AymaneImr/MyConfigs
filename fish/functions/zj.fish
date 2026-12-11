function zj --description "zj [layout]: attach/create a zellij session named after this project"
    # layout: main (default) | dev | ops  (files in ~/.config/zellij/layouts)
    set -l layout main
    test (count $argv) -ge 1; and set layout $argv[1]

    set -l name (__zj_session_name)
    set -l sessions (zellij list-sessions --no-formatting 2>/dev/null | awk '{print $1}')

    if set -q ZELLIJ
        # Inside zellij: create the session in the background if it's new
        # (it starts in $PWD), then move this client to it. The ZELLIJ vars are
        # hidden so --layout doesn't just open tabs in the current session.
        if not contains -- $name $sessions
            env -u ZELLIJ -u ZELLIJ_SESSION_NAME -u ZELLIJ_PANE_ID \
                zellij --layout $layout attach --create-background $name
        end
        zellij action switch-session $name
        return
    end

    # Outside zellij: attach if the session exists, otherwise create it.
    if contains -- $name $sessions
        zellij attach $name
    else
        zellij --session $name --new-session-with-layout $layout
    end
end
