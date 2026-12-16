#!/bin/sh
# Run wofi with wofi/local.css when it exists, else style.css.
# local.css should start with: @import "style.css";
style="$HOME/.config/wofi/style.css"
[ -f "$HOME/.config/wofi/local.css" ] && style="$HOME/.config/wofi/local.css"
exec wofi --style "$style" "$@"
