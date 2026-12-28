#!/bin/sh
# Times the playground from the command line to its first frame: the build, then a few launches.
# usage: scripts/bench_startup.sh [--dev | --release] [LAUNCHES]
# Each launch opens a window for a moment. To time the build after an edit, make the edit and then run this.
cd "$(dirname "$0")/.." || exit 2
mode=
case "$1" in --dev | --release) mode=$1; shift ;; esac
runs=${1:-5}
now() { perl -MTime::HiRes=time -e 'printf "%d\n", time * 1000'; }

# The first run builds whatever is out of date, so its extra time is the build.
i=0
while [ "$i" -le "$runs" ]; do
    from=$(now)
    # $mode is unquoted so that an empty one adds no argument.
    out=$(blood run $mode playground.main -- --time-startup 2>&1) || { echo "$out" >&2; exit 1; }
    took=$(($(now) - from))
    if [ "$i" -eq 0 ]; then label="with build"; else label="launch $i"; fi
    echo "$label: command to exit $took ms; $(echo "$out" | grep '^startup:')"
    i=$((i + 1))
done
