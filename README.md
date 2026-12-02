# chaos-theme

A two-line terminal prompt with detailed git status and time since last commit,
plus the matching RStudio *Chaos* neon color palettes for Ghostty.

The prompt is based on [Chaos-Zsh](https://github.com/kusamaxi/chaos-zsh)
(inspired by `dogenpunk/smt`), reimplemented standalone: no Oh-My-Zsh, no
plugins, `git` is the only dependency. This repo carries the zsh original and a
faithful bash port with identical output.

```
mac ~/Work/chaos-theme main✚✹          12m
❯
mac ~/Work/thesis_repo main✹           2h14m
⏎ ⚙2 ±
```

## What you get

- **Line 1** — host, path (`~`-abbreviated), Python/conda env, git branch, git
  status flags (`✭` untracked, `✹` modified, `✚` added, `✖` deleted, `➜` renamed,
  `═` conflicted), and the time since the last commit right-aligned (green
  <10 min, yellow <30 min, red older, cyan when the tree is clean).
- **Line 2** — `⏎` when the last command failed, `⚙N` per background jobs, and
  the prompt char: `❯` plain dir, `±` inside a git work tree, red `#` as root.

## Layout

| Path | Purpose |
| --- | --- |
| `themes/chaos.zsh` | zsh prompt (`PROMPT` + `RPROMPT`) |
| `themes/chaos.bash` | bash port (`PROMPT_COMMAND`, bash 3.2+, macOS-safe) |
| `ghostty/chaos-dark` | Ghostty theme: Chaos neon on near-black |
| `ghostty/chaos-light` | Ghostty theme: Chaos hues darkened for paper background |

## Install

**zsh** — add to `~/.zshrc`:

```sh
source ~/Work/chaos-theme/themes/chaos.zsh
```

**bash** — add to `~/.bashrc` (or `~/.bash_profile` for login shells on macOS):

```sh
source ~/Work/chaos-theme/themes/chaos.bash
```

**Ghostty** — copy the palettes into the theme directory (or symlink), then set
`theme = chaos-dark` / `theme = chaos-light` in `~/.config/ghostty/config`:

```sh
cp ghostty/chaos-dark ghostty/chaos-light ~/.config/ghostty/themes/
```

`install.sh` does the Ghostty copy for you; it never touches your shell rc files.

## Credits

- Prompt concept: kusamaxi/chaos-zsh (original README survives only on the
  Wayback Machine), itself inspired by dogenpunk/smt.
- Colors: the RStudio "Chaos" editor theme ANSI palette, remixed for dark and
  light terminal backgrounds.
