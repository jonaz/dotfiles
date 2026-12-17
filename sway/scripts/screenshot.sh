#!/bin/sh

# Denna sektion är avgörande. Den säkerställer att skriptet har
# tillgång till de miljövariabler som behövs för grafiska program.
if [ -f ~/.profile ]; then
    . ~/.profile
fi
export XDG_CURRENT_DESKTOP=sway

mkdir -p ~/Screenshots

# Hela ditt kommando, exakt som det fungerar i terminalen
grim -t ppm -g "$(slurp -d)" - | ~/.cargo/bin/satty -f - \
    --initial-tool=arrow \
    --copy-command=wl-copy \
    --output-filename="$HOME/Screenshots/%Y-%m-%dT%H:%M:%S.png" \
    --actions-on-escape="save-to-clipboard,exit" \
    --brush-smooth-history-size=5 \
    --disable-notifications
