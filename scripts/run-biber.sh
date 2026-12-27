#!/bin/sh
set -eu

# TeX Live's universal Biber launcher calls Xcode's lipo. Use the separately
# installed Command Line Tools to extract the native executable when available.
# This does not change Xcode settings or accept any license agreements.
biber_source=$(command -v biber)
biber_lipo=/Library/Developer/CommandLineTools/usr/bin/lipo
if [ "$(uname -s)" = Darwin ] && [ -x "$biber_lipo" ]; then
    biber_tmp_dir=$(mktemp -d "${TMPDIR:-/tmp}/dissertation-biber.XXXXXX")
    trap 'rm -rf "$biber_tmp_dir"' EXIT HUP INT TERM
    if "$biber_lipo" "$biber_source" -thin "$(uname -m)" \
        -output "$biber_tmp_dir/biber" 2>/dev/null; then
        "$biber_tmp_dir/biber" "$@"
        exit $?
    fi
fi

"$biber_source" "$@"
