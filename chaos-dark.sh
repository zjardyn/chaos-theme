# Chaos — dark palette. Source from ~/.zshrc or ~/.bashrc.
# Recolors ANSI colors, fg/bg/cursor/selection via OSC (needs OSC 4:
# Ghostty, kitty, WezTerm, alacritty, iTerm2, xterm; tmux: allow-passthrough).

case ${TERM:-} in
  xterm*|ghostty|kitty|wezterm|alacritty|iterm*)
    printf '\033]4;0;#141414;1;#CF6A4C;2;#58C554;3;#FDC251;4;#00AEEF;5;#BE53E6;6;#1EDAFB;7;#E6E1DC;8;#595959;9;#FF308F;10;#8DFF0A;11;#FFFF89;12;#7587A6;13;#BE53E6;14;#1EDAFB;15;#FFFFFF\007'
    printf '\033]10;#E6E1DC;11;#161616;12;#FFFFFF\007'
    printf '\033]17;#E6E1DC;19;#494836\007'
    ;;
esac
