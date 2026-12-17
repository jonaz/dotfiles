#!/bin/bash
# Spread the workspaces over the screens at work (sway):
#   1 on PRIMARY, 2 on the laptop screen, 3-10 on SECONDARY.
#
# Usage: workScreenLayout.sh [-n] [PRIMARY [SECONDARY]]
#   PRIMARY, SECONDARY  output names, as `swaymsg -t get_outputs` lists them.
#                       Without them: the leftmost and the rightmost external
#                       screen. With one external screen, both are that one.
#   -n                  only print the sway commands
#
# Moves the workspaces that exist, and makes these their preferred outputs,
# so the ones you open later land there too (until sway reloads).
set -e

dry=
if [ "$1" = -n ]; then
	dry=1
	shift
fi

outputs=$(swaymsg -t get_outputs -r)
active=$(jq -r '.[] | select(.active).name' <<<"$outputs")
laptop=$(jq -r '[.[] | select(.active and (.name | startswith("eDP")))][0].name // empty' <<<"$outputs")
mapfile -t external < <(jq -r '[.[] | select(.active and (.name | startswith("eDP") | not))] | sort_by(.rect.x, .rect.y) | .[].name' <<<"$outputs")

primary=${1:-${external[0]}}
secondary=${2:-${external[-1]}}
if [ -z "$primary" ] || [ -z "$secondary" ]; then
	echo "No external screen, nothing to spread over. Active outputs:" >&2
	echo "$active" >&2
	exit 1
fi
for o in "$primary" "$secondary"; do
	if ! grep -qxF -- "$o" <<<"$active"; then
		echo "$o is not an active output. Active outputs:" >&2
		echo "$active" >&2
		exit 1
	fi
done

target() {
	case $1 in
	1) echo "$primary" ;;
	2) echo "${laptop:-$primary}" ;; # lid closed: no laptop screen
	*) echo "$secondary" ;;
	esac
}

cmds=()
for ws in {1..10}; do
	cmds+=("workspace $ws output $(target "$ws")")
done

workspaces=$(swaymsg -t get_workspaces -r)
current=$(jq -r '.[] | select(.focused).name' <<<"$workspaces")
while IFS=$'\t' read -r num name output; do
	to=$(target "$num")
	if [ "$output" != "$to" ]; then
		cmds+=("workspace \"$name\"" "move workspace to output $to")
	fi
done < <(jq -r '.[] | select(.num >= 1 and .num <= 10) | "\(.num)\t\(.name)\t\(.output)"' <<<"$workspaces")
cmds+=("workspace \"$current\"")

if [ -n "$dry" ]; then
	printf '%s\n' "${cmds[@]}"
	exit 0
fi
swaymsg -q "$(IFS=';'; echo "${cmds[*]}")"
