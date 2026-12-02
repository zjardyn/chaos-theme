# chaos-light.sh — the RStudio Chaos palette for paper-background terminals.
# Chaos hues darkened for contrast on the light background. Same OSC recolor
# of the 16 ANSI slots plus background, foreground, cursor and selection.
#
# Add to ~/.zshrc or ~/.bashrc:
#   source ~/Work/chaos-theme/chaos-light.sh

case ${TERM:-} in
  xterm*|ghostty|kitty|wezterm|alacritty|iterm*)
    # palette 0-15
    printf '\033]4;0;#262626;1;#B5432B;2;#3A8C36;3;#A87E00;4;#0077B8;5;#9137C2;6;#0089B6;7;#5A5A52;8;#6E6E6E;9;#C7156E;10;#2F7A00;11;#A08C00;12;#4F698C;13;#9137C2;14;#0089B6;15;#262626\007'
    # default foreground, background, cursor
    printf '\033]10;#262626;11;#F4F1EA;12;#262626\007'
    # selection foreground, selection background
    printf '\033]17;#262626;19;#D5CFB4\007'
    ;;
esac
