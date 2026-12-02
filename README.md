# chaos-theme

The RStudio **Chaos** neon color palette, packaged for your shell and for
Ghostty. Colors only, no prompt or other functionality.

## Use it in zsh or bash

Add one line to your `~/.zshrc` or `~/.bashrc`:

```sh
source ~/Work/chaos-theme/chaos-dark.sh    # neon on near-black
source ~/Work/chaos-theme/chaos-light.sh   # Chaos hues on paper
```

Each script recolors the current terminal tab with OSC escape sequences: the
16 ANSI slots, plus default foreground, background, cursor and selection.
Works in any xterm-compatible terminal that honors OSC 4 (Ghostty, kitty,
WezTerm, alacritty, iTerm2, xterm). Under tmux add
`set -g allow-passthrough on` to `~/.tmux.conf` (tmux 3.3+); plain Terminal.app
does not support OSC 4 and the scripts quietly do nothing there.

## Ghostty native themes

`ghostty/chaos-dark` and `ghostty/chaos-light` are the same palettes as
standalone Ghostty theme files (they also set background opacity), for people
who prefer a static `theme = chaos-dark` in `~/.config/ghostty/config` over a
per-tab shell recolor:

```sh
cp ghostty/chaos-dark ghostty/chaos-light ~/.config/ghostty/themes/
```

`install.sh` does that copy for you; it never touches your shell rc files.

## Layout

| Path | Purpose |
| --- | --- |
| `chaos-dark.sh` | sourceable OSC palette, dark |
| `chaos-light.sh` | sourceable OSC palette, light |
| `ghostty/chaos-dark` | Ghostty theme file, dark (incl. opacity) |
| `ghostty/chaos-light` | Ghostty theme file, light (incl. opacity) |
| `install.sh` | copies the Ghostty themes |

## Credits

The RStudio "Chaos" editor theme ANSI palette, remixed for dark and light
terminal backgrounds.
