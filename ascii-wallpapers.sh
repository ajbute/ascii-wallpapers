#!/bin/bash

ASCII_DIR="$HOME/Pictures/AsciiWallpapers"

#Hide the cursor
tput civis

#Restore cursor on exit
cleanup() {
    tput cnorm
    clear
    exit 0
}

trap cleanup INT TERM

last_file=""

while true; do
    clear

    FILE="$last_file"

    # Keep picking until it differs
    while [[ "$FILE" == "$last_file" ]]; do
        FILE=$(find "$ASCII_DIR" -type f | shuf -n 1)
    done
    last_file="$FILE"

    mapfile -t lines < "$FILE"

    # Terminal Size
    term_rows=$(tput lines)
    term_cols=$(tput cols)

    #Ascii art size
    art_rows=${#lines[@]}
    art_cols=0
    for line in "${lines[@]}"; do
        [[ ${#line} -gt $art_cols ]] && art_cols=${#line}
    done

    # Centering offsets
    top_padding=$(( (term_rows - art_rows) / 2 ))
    left_padding=$(( (term_cols - art_cols) / 2 ))

    # Print top padding
    for ((i = 0; i < top_padding; i++)); do
        echo
    done

    # Print each line with left padding
    for line in "${lines[@]}"; do
        printf "%*s%s\n" "$left_padding" "" "$line"
    done

    # Show clock
    echo
    printf "%*sTime: %s\n" "$left_padding" "" "$(date +"%A, %B %d %Y - %I:%M:%S %p")"

    for i in {1..10}; do
        sleep 1
    done
done
