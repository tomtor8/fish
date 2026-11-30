#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)

if not command -q buku
    notify-send -i dialog-error Error "Buku bookmark manager not found!"
    exit 1
end

if not command -q zen
    notify-send -i dialog-error Error "Zen browser binary not found!"
    exit 1
end

# Select the bookmark
# Fuzzel exit status is captured automatically in $status
set -l selection (~/.local/bin/buku --nostdin -p -f 5 | \
    awk -F'\t' '{tag=($3!="") ? " # "$3 : ""; print $1 " | " $2 " " tag}' | \
    fuzzel --dmenu -p "Bookmarks > " --width=60)

set exit_status $status

# Escape from fuzzel
test $exit_status -eq 2
and exit

# Other errors
test $exit_status -eq 1
and begin
    notify-send -i dialog-error Error "Fuzzel item selection error!"
    exit 1
end

# Check if a selection was made (exit status 0) or if specific exit status 10 was triggered
# A more "idiomatic" Fish way to handle the exit status check
# exit status 10 is triggered by pressing `Alt+1`, exit status 0 is default `Enter`
if test -z "$selection"
    notify-send -i dialog-error Error "Empty item selected in Fuzzel!"
    exit 1
end

set id (echo "$selection" | awk '{print $1}')
set url (~/.local/bin/buku -p "$id" --format 1 | awk -F'\t' '{print $2}')

switch "$desktop"
    case umbriel
        umbriel msg spawn ~/.local/bin/zen --new-tab "$url"
        or begin
            notify-send -i dialog-error Error "Umbriel failed to spawn Zen browser!"
            exit 1
        end
    case hyprland
        echo "Hyprland commands go here"
    case niri
        echo "Niri commands go here"
    case '*'
        notify-send -i dialog-error Error "This desktop doesn't support this script!"
        exit 1
end
