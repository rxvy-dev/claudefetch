#!/bin/sh
set -e
dest="${PREFIX:-$HOME/.local}/bin"
mkdir -p "$dest"
install -m 755 "$(dirname "$0")/claudefetch" "$dest/claudefetch"
echo "installed to $dest/claudefetch"
case ":$PATH:" in *":$dest:"*) ;; *) echo "note: add $dest to your PATH";; esac
