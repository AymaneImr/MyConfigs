function zjp --description "Pick a folder (zoxide + fzf) and jump to its zellij session"
    # needs: zoxide fzf  (pacman -S zoxide fzf)
    set -l dir (zoxide query --list | fzf --reverse --prompt="project > ")
    test -n "$dir"; or return

    cd $dir; and zj
end
