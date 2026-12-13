#!/usr/bin/env fish

set -l vivaldi_browser /opt/vivaldi/vivaldi
set -l buku_bookmarks $HOME/.local/bin/buku

if not test -x $buku_bookmarks
    notify-send -i dialog-error Error "Buku bookmark manager not found!"
    exit 1
end

if not test -x $vivaldi_browser
    notify-send -i dialog-error Error "Vivaldi browser binary not found!"
    exit 1
end

# Select the bookmark
# Fuzzel exit status is captured automatically in $status
set -l selection ($buku_bookmarks --nostdin -p -f 5 | \
    awk -F'\t' '{tag=($3!="") ? " # "$3 : ""; print $1 " | " $2 " " tag}' | \
    fuzzel --dmenu -p "Bookmarks > " --width=60)

set -l exit_status $status

# Escape from fuzzel
test $exit_status -eq 2
and exit 0

# Other errors
test $exit_status -eq 1
and begin
    notify-send -i dialog-error Error "Fuzzel item selection error!"
    exit 1
end

if test -z "$selection"
    notify-send -i dialog-error Error "Empty item selected in Fuzzel!"
    exit 1
end

set -l id (string split -f1 ' ' -- $selection)
set -l url ($buku_bookmarks -p "$id" --format 1 | awk -F'\t' '{print $2}')

if test -z "$url"
    notify-send -i dialog-error Error "Could not get URL for bookmark $id!"
    exit 1
end

# run the command in a new session
setsid -f $vivaldi_browser --new-tab $url >/dev/null 2>&1
or begin
    notify-send -i dialog-error Error "Vivaldi browser failed to launch!"
    exit 1
end
