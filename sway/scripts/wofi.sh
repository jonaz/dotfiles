#!/bin/sh
# Run wofi with wofi/local.css when it exists, else style.css.
# local.css should start with: @import "style.css";
# wofi resolves that import against the working directory, hence the cd.
cd "$HOME/.config/wofi" || exit 1
style=style.css
[ -f local.css ] && style=local.css
exec wofi --style "$style" "$@"
