#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)
set -l actions_file

switch "$desktop"
    case umbriel
        set actions_file ~/Projects/fish/other/umbriel-actions.txt
    case hyprland
        set actions_file ~/Projects/fish/other/hyprland-actions.txt
    case niri
        set actions_file ~/Projects/fish/other/niri-actions.txt
    case '*'
        notify-send -i dialog-warning Warning "No actions are associated with the current desktop!"
        exit 1
end

test -e "$actions_file"
or begin
    notify-send -i dialog-error Error "Actions File doesn't Exist for: $XDG_CURRENT_DESKTOP"
    exit 1
end

set -l pick (
    sort --ignore-case --stable --field-separator '#' --key 2,2 $actions_file |
    fuzzel --dmenu --width 60 --prompt "Actions > " \
        --nth-delimiter="#" --accept-nth="1" --with-nth="2"
)

set -l fuzzel_status $status

test $fuzzel_status -eq 2
and exit

set pick (string trim -- "$pick")

eval "$pick"
