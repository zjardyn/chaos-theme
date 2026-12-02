# Chaos — light palette. Source from ~/.zshrc or ~/.bashrc.
# Recolors ANSI colors, fg/bg/cursor/selection via OSC (needs OSC 4:
# Ghostty, kitty, WezTerm, alacritty, iTerm2, xterm; tmux: allow-passthrough).

case ${TERM:-} in
  xterm*|ghostty|kitty|wezterm|alacritty|iterm*)
    printf '\033]4;0;#262626;1;#B5432B;2;#3A8C36;3;#A87E00;4;#0077B8;5;#9137C2;6;#0089B6;7;#5A5A52;8;#6E6E6E;9;#C7156E;10;#2F7A00;11;#A08C00;12;#4F698C;13;#9137C2;14;#0089B6;15;#262626\007'
    printf '\033]10;#262626;11;#F4F1EA;12;#262626\007'
    printf '\033]17;#262626;19;#D5CFB4\007'
    ;;
esac
