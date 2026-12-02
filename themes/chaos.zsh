# chaos.zsh — standalone zsh prompt based on Chaos-Zsh (kusamaxi/chaos-zsh)
# Surviving README (Wayback, 2025-08-25): inspired by dogenpunk/smt; detailed Git
# status + time since last commit, Python env, error and background-job indicators.
# Self-contained: no Oh-My-Zsh, no plugins. True-color ANSI works in Ghostty.

setopt prompt_subst

# ANSI colors are readable on Ghostty's Catppuccin Latte theme.

_chaos_git_branch() {
  command git symbolic-ref --quiet --short HEAD 2>/dev/null ||
    command git rev-parse --short HEAD 2>/dev/null
}

_chaos_git_status() {
  local flags='' st
  st=$(command git status --porcelain 2>/dev/null) || return
  [[ $st == *'??'* ]] && flags+='%F{cyan}✭%f'
  [[ $st == *'M '* || $st == *' M'* ]] && flags+='%F{blue}✹%f'
  [[ $st == *'A '* || $st == *'??'* ]] && flags+='%F{green}✚%f'
  [[ $st == *'D '* || $st == *' D'* ]] && flags+='%F{red}✖%f'
  [[ $st == *'R '* ]] && flags+='%F{magenta}➜%f'
  [[ $st == *'UU'* ]] && flags+='%F{yellow}═%f'
  print -rn -- "$flags"
}

_chaos_time_since_commit() {
  command git rev-parse --git-dir >/dev/null 2>&1 || return
  local last now secs mins hours days color
  last=$(command git -c log.showSignature=false log --pretty=format:'%at' -1 2>/dev/null) || return
  now=$(date +%s)
  secs=$(( now - last )); mins=$(( secs / 60 )); hours=$(( mins / 60 )); days=$(( hours / 24 ))
  if [[ -z $(command git status -s 2>/dev/null) ]]; then
    color='cyan'                      # clean: neutral
  elif (( mins > 30 )); then
    color='red'
  elif (( mins > 10 )); then
    color='yellow'
  else
    color='green'
  fi
  if (( days > 0 )); then
    print -rn -- "%F{$color}${days}d$((hours%24))h%f"
  elif (( hours > 0 )); then
    print -rn -- "%F{$color}${hours}h$((mins%60))m%f"
  else
    print -rn -- "%F{$color}${mins}m%f"
  fi
}

_chaos_python_env() {
  local env="${VIRTUAL_ENV:-${CONDA_DEFAULT_ENV:-}}"
  [[ -n $env ]] && print -rn -- "%F{magenta}(${env:t})%f "
}

_chaos_prompt_char() {
  if (( EUID == 0 )); then print -n -- '%F{red}#%f'
  elif command git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    print -n -- '%F{green}±%f'
  else
    print -n -- '%F{blue}❯%f'
  fi
}

PROMPT='%F{blue}%m%f %F{cyan}%~%f $(_chaos_python_env)$(_chaos_git_branch)$(_chaos_git_status)
%(?..%F{red}⏎%f )%(1j.%F{yellow}⚙%j%f )$(_chaos_prompt_char) '
RPROMPT='$(_chaos_time_since_commit)'
