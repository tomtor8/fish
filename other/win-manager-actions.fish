#!/usr/bin/env fish

set -l desktop (string lower -- $XDG_CURRENT_DESKTOP)
set -l actions_file
set -l placeholder_text

if test "$desktop" = hyprland
    set -l hypr_settings $HOME/.config/hypr/lua/local-settings.lua
    test -e $hypr_settings
    and set placeholder_text (string match -rg '^\s*layout_global\s*=\s*"([^"]*)"' < $hypr_settings)
else if test "$desktop" = umbriel
    set placeholder_text (umbriel workspaces --json | jq -r '.[] | select(.focused) | .layout')
else
    set placeholder_text "$desktop"
end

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
    fuzzel --dmenu --width 60 --placeholder " Global layout: $placeholder_text" --prompt "Actions > " \
        --nth-delimiter="#" --accept-nth="1" --with-nth="2"
)

set -l fuzzel_status $status

test $fuzzel_status -eq 2
and exit

set pick (string trim -- "$pick")

eval "$pick"
