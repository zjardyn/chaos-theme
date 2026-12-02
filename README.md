# chaos-theme

The Chaos neon color palette for your shell and for Ghostty. Colors only, no
prompt or other functionality.

Add to your `~/.zshrc` or `~/.bashrc`:

```sh
source ~/Work/chaos-theme/chaos-dark.sh    # neon on near-black
source ~/Work/chaos-theme/chaos-light.sh   # Chaos hues on paper
```

Each script recolors the current terminal tab via OSC escapes: the 16 ANSI
slots plus default foreground, background, cursor and selection. Needs a
terminal that honors OSC 4 (Ghostty, kitty, WezTerm, alacritty, iTerm2,
xterm; under tmux set `allow-passthrough on`; Terminal.app no-ops).

For a static Ghostty setup, use the same palettes as Ghostty theme files
(they also set background opacity) instead of the shell scripts:

```sh
cp ghostty/chaos-dark ghostty/chaos-light ~/.config/ghostty/themes/
```

then `theme = chaos-dark` (or `theme = light:chaos-light,dark:chaos-dark`)
in `~/.config/ghostty/config`.
