set -gx ZELLIJ_AUTO_EXIT true
set -gx MANROFFOPT "-c"

if command -q dircolors
    if test -r ~/.dircolors
        eval (dircolors -c ~/.dircolors)
    else
        eval (dircolors -c)
    end
    set -gx LS_COLORS "$LS_COLORS:ow=30;44:"
end

set -gx LESS_TERMCAP_mb \e'[1;31m'
set -gx LESS_TERMCAP_md \e'[1;36m'
set -gx LESS_TERMCAP_me \e'[0m'
set -gx LESS_TERMCAP_so \e'[01;33m'
set -gx LESS_TERMCAP_se \e'[0m'
set -gx LESS_TERMCAP_us \e'[1;32m'
set -gx LESS_TERMCAP_ue \e'[0m'

if status --is-interactive
    if command -q ls
        alias ls='ls --color=auto'
    end
    if command -q grep
        alias grep='grep --color=auto'
        alias fgrep='fgrep --color=auto'
        alias egrep='egrep --color=auto'
    end
    if command -q diff
        alias diff='diff --color=auto'
    end
    if command -q ip
        alias ip='ip --color=auto'
    end

    alias ll='ls -l'
    alias la='ls -A'
    alias l='ls -CF'
    alias v='nvim'
    alias bat='batcat'
    alias fd='fdfind'

    alias sp='zellij action new-pane --direction down'
    alias vsp='zellij action new-pane --direction right'

    if command -q fzf
        fzf --fish | source
    end

    if command -q zoxide
        zoxide init fish | source
    end

    if command -q zellij; and not set -q ZELLIJ
        exec zellij
    end
end