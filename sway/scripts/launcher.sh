#!/bin/bash
FZF_CMD="$HOME/.fzf/bin/fzf"

APP_LIST=$(
    find /usr/share/applications/ ~/.local/share/applications/ -name "*.desktop" -type f -exec grep -L "NoDisplay=true" {} + | while read -r file; do
        if grep -q "Terminal=true" "$file"; then
            continue
        fi
        name=$(grep '^Name=' "$file" | head -n 1 | cut -d'=' -f2-)
        exec_cmd=$(grep '^Exec=' "$file" | head -n 1 | cut -d'=' -f2- | sed 's/ %[a-zA-Z].*//')
        if [ -n "$name" ] && [ -n "$exec_cmd" ]; then
            echo "$name;$exec_cmd"
        fi
    done | sort -u
)

CHOSEN=$(
    echo "$APP_LIST" | while IFS=';' read -r name cmd; do
        # Skriv bara ut namnet till fzf:s söklista
        echo "$name"
    done | $FZF_CMD --height=100% --border
)

if [ -n "$CHOSEN" ]; then
    COMMAND_LINE=$(echo "$APP_LIST" | grep -m 1 "^${CHOSEN};")
    COMMAND_TO_RUN=$(echo "$COMMAND_LINE" | cut -d';' -f2-)

    swaymsg exec -- "$COMMAND_TO_RUN"
fi
