#!/bin/sh
# (Re)start waybar. Your own style and config are optional (see README.md):
#   local/waybar/style.css     in place of style.css; GTK CSS fails on a
#                              missing @import, so the file is picked here.
#                              To extend the base, start it with:
#                              @import "../../waybar/style.css";
#   local/waybar/config.jsonc  in place of config.jsonc
# waybar/local.css and waybar/config.local.jsonc are the old places, used until
# ./migrate-local moves them. local/ wins when both exist.
base="$HOME/.config/waybar"
own="$HOME/.config/dotfiles-local/waybar"

style="$base/style.css"
for f in "$base/local.css" "$own/style.css"; do
	[ -f "$f" ] && style="$f"
done

set --
for f in "$base/config.local.jsonc" "$own/config.jsonc"; do
	[ -f "$f" ] && set -- -c "$f"
done

pkill -x -u "$(id -u)" waybar
exec waybar "$@" -s "$style"
