#!/usr/bin/env bash
# chaos-theme installer: copies the Ghostty palettes into the Ghostty themes
# directory. Deliberately does not touch shell rc files; source the theme files
# yourself (see README.md).
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)

dest="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty/themes"
mkdir -p "$dest"
cp "$here/ghostty/chaos-dark" "$here/ghostty/chaos-light" "$dest/"
echo "Ghostty themes installed to $dest"
echo "Set 'theme = chaos-dark' or 'theme = chaos-light' in ~/.config/ghostty/config"
echo
echo "Prompt (zsh):   source $here/themes/chaos.zsh"
echo "Prompt (bash):  source $here/themes/chaos.bash"
