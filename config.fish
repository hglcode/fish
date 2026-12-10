status is-interactive || exit 0

# start-hyprland startplasma-wayland
[ "$(tty)" = "/dev/tty1" ] && [ -z "$DISPLAY" ] && [ "$(id -u -n)" = "l" ] && exec start-hyprland

set -U fish_greeting ''
set -U fish_prompt_pwd_dir_length 0
#set -x FZF_DEFAULT_COMMAND 'fd -I --hidden --follow --exclude .git'

if not contains -- $HOME/.local/share/man $MANPATH
    set -gx MANPATH $HOME/.local/share/man $MANPATH
end

zoxide init fish | source
atuin init fish | source

function reset_cursor_shape --on-event fish_postexec
    printf '\e[0 q'
end
