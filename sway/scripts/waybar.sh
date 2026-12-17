#!/bin/sh
# (Re)start waybar. Your own style and config are optional (see README.md):
#   local/waybar/style.css     in place of style.css; GTK CSS fails on a
#                              missing @import, so the file is picked here.
#                              To extend the base, start it with:
#                              @import "../../waybar/style.css";
#   local/waybar/config.jsonc  in place of config.jsonc
base="$HOME/.config/waybar"
own="$HOME/.config/dotfiles-local/waybar"

style="$base/style.css"
[ -f "$own/style.css" ] && style="$own/style.css"

set --
[ -f "$own/config.jsonc" ] && set -- -c "$own/config.jsonc"

pkill -x -u "$(id -u)" waybar
exec waybar "$@" -s "$style"
