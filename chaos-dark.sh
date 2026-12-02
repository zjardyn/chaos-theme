# chaos-dark.sh — the RStudio Chaos neon palette for any xterm-compatible
# terminal (Ghostty, kitty, WezTerm, alacritty, iTerm2, xterm). Recolors the
# 16 ANSI slots plus background, foreground, cursor and selection of the
# current terminal tab via OSC escape sequences.
#
# Add to ~/.zshrc or ~/.bashrc:
#   source ~/Work/chaos-theme/chaos-dark.sh

case ${TERM:-} in
  xterm*|ghostty|kitty|wezterm|alacritty|iterm*)
    # palette 0-15
    printf '\033]4;0;#141414;1;#CF6A4C;2;#58C554;3;#FDC251;4;#00AEEF;5;#BE53E6;6;#1EDAFB;7;#E6E1DC;8;#595959;9;#FF308F;10;#8DFF0A;11;#FFFF89;12;#7587A6;13;#BE53E6;14;#1EDAFB;15;#FFFFFF\007'
    # default foreground, background, cursor
    printf '\033]10;#E6E1DC;11;#161616;12;#FFFFFF\007'
    # selection foreground, selection background
    printf '\033]17;#E6E1DC;19;#494836\007'
    ;;
esac
