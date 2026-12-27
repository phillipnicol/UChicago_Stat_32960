#!/bin/sh
# Refresh the public copies of selected files after a successful build.
set -eu
cd "$(dirname "$0")"
mkdir -p docs/assets
for source in notes/stat_32960.pdf syllabus/syllabus.pdf slides/01-introduction/intro.pdf
do
    target="docs/assets/${source##*/}"
    if [ -f "$source" ]; then
        cmp -s "$source" "$target" || cp "$source" "$target"
    elif [ ! -f "$target" ]; then
        echo "Missing course material: $source" >&2
        exit 1
    fi
done
