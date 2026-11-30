#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)

argparse --max-args=0 --exclusive logout,reboot,shutdown \
    l/logout r/reboot s/shutdown -- $argv
or begin
    notify-send -i dialog-error Error "Incorrect arguments for noctalia session script!"
    exit 1
end

switch "$desktop"
    case hyprland
        if set -q _flag_l
            command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown
            or hyprctl dispatch 'hl.dsp.exit()'
        else if set -q _flag_r
            hyprshutdown -t 'Restarting...' --post-cmd reboot
            or systemctl reboot
        else if set -q _flag_s
            hyprshutdown -t 'Shutting down...' --post-cmd 'shutdown -P 0'
            or systemctl poweroff
        end
    case umbriel
        if set -q _flag_l
            umbriel msg session-quit skip-confirmation
            or noctalia msg session logout
        else if set -q _flag_r
            noctalia msg session reboot
            or systemctl reboot
        else if set -q _flag_s
            noctalia msg session shutdown
            or systemctl poweroff
        end
    case niri
        if set -q _flag_l
            niri msg action quit skip-confirmation=true
            or noctalia msg session logout
        else if set -q _flag_r
            noctalia msg session reboot
            or systemctl reboot
        else if set -q _flag_s
            noctalia msg session shutdown
            or systemctl poweroff
        end
    case '*'
        exit
end
