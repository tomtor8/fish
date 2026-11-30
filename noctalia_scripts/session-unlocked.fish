#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)

switch "$desktop"
    case hyprland
        hyprctl dispatch "hl.dsp.focus({ workspace = 1 })"
    case umbriel
        exit 0
    case '*'
        exit 0
end
