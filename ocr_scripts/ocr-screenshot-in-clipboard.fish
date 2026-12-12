#!/usr/bin/env fish

set STRIP_NEWLINES false

# languages: eng | slk | spa | hun | rus
set -l lang
set -l lang_file ~/Projects/fish/ocr_scripts/ocr-lang.txt

# ocr-lang.txt must be ignored by git, contains only one line 
# with ONE language code of the following: eng|slk|hun|rus|spa
# check out get-ocr-lang and set-ocr-lang FISH functions
if not test -e $lang_file
    notify-send -i dialog-warning "File Error" "Create file ocr-lang.txt ignored by git in ocr_scripts! Defaulting to ENG OCR!"
    set lang eng
end

# read first line of ocr-lang.txt
if test -z "$lang"
    if read -f line <$lang_file
        set lang (string trim -- "$line")
    else
        notify-send -i dialog-warning "File Read Error" "Check file ocr-lang.txt in ocr_scripts! Defaulting to ENG OCR!"
        set lang eng
    end
end

if not contains "$lang" eng slk spa rus hun
    notify-send -i dialog-warning "OCR Lang Error" "Defaulting to ENG OCR Check file ocr-lang.txt in ocr_scripts!"
    set lang eng
end

# iterate through the list of arguments
for arg in $argv
    if test $arg = --strip-newlines
        set STRIP_NEWLINES true
    end
end

sleep 0.5s

set -l geometry (slurp -c "#74c7ecff" -d)
test -n "$geometry"
or exit 0

grim -g "$geometry" - | wl-copy

sleep 0.5s

set OCR_OUTPUT (wl-paste | tesseract stdin stdout -l $lang 2>/dev/null | string collect)

if test "$STRIP_NEWLINES" = true
    # Use 'string join' to replace newlines with spaces and 'string trim' to clean up
    echo -n "$OCR_OUTPUT" | string join " " | string replace -ra ' +' ' ' | string trim | wl-copy
    notify-send -i dialog-information "OCR: Lang $lang" "Copied to clipboard & newlines removed." -t 3000
else
    echo "$OCR_OUTPUT" | wl-copy
    notify-send -i dialog-information "OCR: Lang $lang" "Copied to clipboard & newlines preserved." -t 3000
end
