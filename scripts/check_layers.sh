#!/bin/sh
# Fails if a library package uses a layer above it. Blood does not check this itself.
cd "$(dirname "$0")/.." || exit 2
bad=0
deny() {
    [ -d "crates/$1" ] || return 0
    if grep -rnE --include='*.blood' "$2" "crates/$1"; then
        echo "crates/$1 uses a layer above it" >&2
        bad=1
    fi
}
deny raikou-core '(raikou\.(style|widgets|playground)|gallery|playground)\.'
deny raikou-style '(raikou\.(widgets|playground)|gallery|playground)\.'
deny raikou-widgets '(raikou\.playground|gallery|playground)\.'
deny raikou-playground '(^|[^.a-z_])(gallery|playground)\.'
exit $bad
