#!/usr/bin/env bash
# Validate every deployed config on this machine.
# Run from the clone after stowing: ./validate.sh
set -u

fail=0
run() {
	local name="$1"
	shift
	if command -v "${1%% *}" >/dev/null 2>&1 || command -v "$1" >/dev/null 2>&1; then
		echo "== $name =="
		if "$@"; then echo "ok: $name"; else
			echo "FAIL: $name"
			fail=1
		fi
	else
		echo "skipped: $name (not installed)"
	fi
}

run "niri" niri validate -c "$HOME/.config/niri/config.kdl"
run "noctalia" noctalia config validate "$HOME/.config/noctalia/config.toml"
run "umbriel" umbriel config validate
run "luciole" luciole config validate "$HOME/.config/luciole/config.toml"

exit "$fail"
