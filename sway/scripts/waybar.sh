#!/bin/sh
# (Re)start waybar with waybar/local.css when it exists, else style.css.
# GTK CSS fails on a missing @import, so the optional file is picked here.
# local.css should start with: @import "style.css";
style="$HOME/.config/waybar/style.css"
[ -f "$HOME/.config/waybar/local.css" ] && style="$HOME/.config/waybar/local.css"
pkill -x -u "$(id -u)" waybar
exec waybar -s "$style"
