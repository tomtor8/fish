#!/usr/bin/env fish

set -l actions_file ~/Projects/fish/umbriel_scripts/umbriel-actions.txt

test -e "$actions_file"
or begin
    notify-send -i dialog-error Error "Umbriel Actions File doesn't Exist"
    exit 1
end

set -l pick (
    sort --ignore-case --stable --field-separator : --key 2,2 $actions_file |
    fuzzel --dmenu --width 60 --prompt "Umbriel Actions > " \
        --nth-delimiter=":" --accept-nth="1" --with-nth="2"
)

set -l fuzzel_status $status

test $fuzzel_status -eq 2
and exit

set pick (string trim -- "$pick")

eval "$pick"
