#!/usr/bin/env fish

if test $XDG_CURRENT_DESKTOP != "umbriel"
    notify-send -i dialog-warning Warning "The current desktop environment is not Umbriel!"
    exit 1
end

# Default dimensions as fractions
set -l width 0.5
set -l height 0.5
set -l delay 0.5

# Parse command-line arguments
if test (count $argv) -ge 1
    set width $argv[1]
end

if test (count $argv) -ge 2
    set height $argv[2]
end

# Helper function to extract window properties for the focused window
function get_focused_win_prop --argument-names prop
    niri msg -j windows | jq -r ".[] | select(.is_focused == true) | $prop"
end

# check if an focused window is floating
# -e flag in jq sets the exit status to 1 if false
if not umbriel focused-window --json | jq -e .floating >/dev/null
    umbriel msg window-toggle-floating
    sleep $delay
end

umbriel msg window-set-primary-extent $width
sleep $delay
umbriel msg window-set-secondary-extent $height
sleep $delay
umbriel msg window-center
