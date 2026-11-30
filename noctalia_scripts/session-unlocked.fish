#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)

switch "$desktop"
    case hyprland
        hyprctl dispatch "hl.dsp.focus({ workspace = 1 })"
        notify-send -i dialog-information Info "Welcome to Hyprland's 1st workspace!"
    case umbriel
        notify-send -i dialog-information Info "No action taken on Umbriel startup"
        exit 0
    case '*'
        exit 0
end
