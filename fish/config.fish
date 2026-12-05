if status is-interactive
    # Commands to run in interactive sessions can go here
end

set -g fish_greeting

set -gx STARSHIP_CONFIG ~/.config/starship/starship.toml
if status is-interactive
    starship init fish | source
end

fzf_configure_bindings --variables=ctrl-alt-v

set -gx FZF_DEFAULT_OPTS "\
--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 \
--color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc \
--color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 \
--color=selected-bg:#45475a,border:#6c7086,label:#cdd6f4 \
--layout=reverse --height=40% --border=rounded --prompt='  ' --pointer='▶'"

# fzf.fish options
set fzf_preview_dir_cmd eza --all --color=always
set fzf_fd_opts --hidden --exclude=.git

if status is-interactive
    zoxide init fish --cmd cd | source
end

if status is-interactive
    # ── ls → eza ─────────────────────────────
    alias ls 'eza --icons=auto --group-directories-first'
    alias ll 'eza -l --icons=auto --group-directories-first --git --header --time-style=relative'
    alias la 'eza -la --icons=auto --group-directories-first --git --header --time-style=relative'
    alias lt 'eza --tree --level=2 --icons=auto --group-directories-first'
    alias lta 'eza --tree --level=2 --icons=auto --group-directories-first -a --git-ignore'

    abbr -a .. 'cd ..'
    abbr -a ... 'cd ../..'
    abbr -a .... 'cd ../../..'
    abbr -a ..... 'cd ../../../..'
    abbr -a ~ 'cd ~'
    abbr -a - 'cd -'

    alias lg lazygit
    alias cat 'bat --paging=never'
    alias grep rg

end
