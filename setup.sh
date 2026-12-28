#! /usr/bin/env bash
#
# Link scripts into the global PATH
set -e

GIT_ROOT="$(git rev-parse --show-toplevel)"

mkdir -p ~/.local/bin
for name in recipe.py; do
    target="$GIT_ROOT/scripts/$name"
    link="$HOME/.local/bin/${name%.py}"
    if ! test -x "$link"; then
        echo "🖇️ $link → $target"
        ln -nfs "$target" "$link"
    fi
done
