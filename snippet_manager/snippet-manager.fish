#!/usr/bin/env fish

set -l snippet_file "$HOME/.local/share/snippets/one_liners/one-liners.txt"
if not test -f "$snippet_file"
    notify-send "Snippet Picker" "File $snippet_file not found."
    exit 1
end

# Select snippet via Fuzzel
set -l selected_line (cat "$snippet_file" | sort | \
    fzf --delimiter "::" --with-nth '{1}' \
    --accept-nth 2 --header "ONE LINERS" < "$snippet_file")
set selected_line (string trim -- "$selected_line")

if test -n "$selected_line"
    wl-copy -- "$selected_line"
    echo "One-liner copied to clipboard:"
    set_color --bold green
    echo "$selected_line"
    set_color normal
else
    echo "Nothing selected!"
end
