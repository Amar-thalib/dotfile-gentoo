#!/bin/sh
# Split otomatis: jendela lebar dibelah ke samping, jendela tinggi ke bawah
swaymsg -t subscribe -m '["window"]' |
    jq --unbuffered -r 'select(.change == "focus") | .container | if .rect.width > .rect.height then "splith" else "splitv" end' |
    while read -r arah; do
        swaymsg "$arah" >/dev/null
    done
