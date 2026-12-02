# chaos.bash — bash port of the chaos prompt (zsh twin: themes/chaos.zsh)
# Two-line prompt: host, dir, Python env, git branch + status flags, with the
# time since last commit right-aligned on line 1; exit-code and background-job
# markers and the prompt char on line 2. Self-contained: git is the only
# dependency. Plain ANSI colors render in the RStudio Chaos palette
# (see ghostty/chaos-dark, ghostty/chaos-light).

shopt -s checkwinsize 2>/dev/null

# \001 ... \002 are the \[ \] zero-width wrappers so readline measures correctly.
_CHAOS_RESET=$'\001\e[0m\002'
_CHAOS_RED=$'\001\e[31m\002'
_CHAOS_GREEN=$'\001\e[32m\002'
_CHAOS_YELLOW=$'\001\e[33m\002'
_CHAOS_BLUE=$'\001\e[34m\002'
_CHAOS_MAGENTA=$'\001\e[35m\002'
_CHAOS_CYAN=$'\001\e[36m\002'

# Strip the \001\e[<n>m\002 wrappers so ${#var} measures visible width.
_chaos_visible() {
  local s=$1
  printf '%s' "${s//$'\001\e['?'m'$'\002'/}"
}

_chaos_git_branch() {
  command git symbolic-ref --quiet --short HEAD 2>/dev/null ||
    command git rev-parse --short HEAD 2>/dev/null
}

_chaos_git_status() {
  local st flags=''
  st=$(command git status --porcelain 2>/dev/null) || return 0
  [[ $st == *'??'* ]] && flags+="$_CHAOS_CYAN✭$_CHAOS_RESET"
  [[ $st == *'M '* || $st == *' M'* ]] && flags+="$_CHAOS_BLUE✹$_CHAOS_RESET"
  [[ $st == *'A '* || $st == *'??'* ]] && flags+="$_CHAOS_GREEN✚$_CHAOS_RESET"
  [[ $st == *'D '* || $st == *' D'* ]] && flags+="$_CHAOS_RED✖$_CHAOS_RESET"
  [[ $st == *'R '* ]] && flags+="$_CHAOS_MAGENTA➜$_CHAOS_RESET"
  [[ $st == *'UU'* ]] && flags+="$_CHAOS_YELLOW═$_CHAOS_RESET"
  printf '%s' "$flags"
}

_chaos_time_since_commit() {
  command git rev-parse --git-dir >/dev/null 2>&1 || return 0
  local last now secs mins hours days color out
  last=$(command git -c log.showSignature=false log --pretty=format:'%at' -1 2>/dev/null) || return 0
  now=$(date +%s)
  secs=$(( now - last )); mins=$(( secs / 60 )); hours=$(( mins / 60 )); days=$(( hours / 24 ))
  if [[ -z $(command git status -s 2>/dev/null) ]]; then
    color=$_CHAOS_CYAN                # clean: neutral
  elif (( mins > 30 )); then
    color=$_CHAOS_RED
  elif (( mins > 10 )); then
    color=$_CHAOS_YELLOW
  else
    color=$_CHAOS_GREEN
  fi
  if (( days > 0 )); then out="${days}d$((hours % 24))h"
  elif (( hours > 0 )); then out="${hours}h$((mins % 60))m"
  else out="${mins}m"; fi
  printf '%s' "${color}${out}$_CHAOS_RESET"
}

_chaos_prompt() {
  local ec=$?
  local host dir branch flags env char pre='' nj line1 vis rp pad

  host=$(hostname -s 2>/dev/null || echo "${HOSTNAME%%.*}")
  dir="${PWD/#$HOME/~}"
  branch=$(_chaos_git_branch)
  flags=''
  [[ -n $branch ]] && flags=$(_chaos_git_status)
  env="${VIRTUAL_ENV:-${CONDA_DEFAULT_ENV:-}}"
  [[ -n $env ]] && env="${env##*/}"

  # line 1: host dir (env) branch + git flags, then right-aligned age
  line1="${_CHAOS_BLUE}${host}${_CHAOS_RESET} ${_CHAOS_CYAN}${dir}${_CHAOS_RESET}"
  vis=$(( ${#host} + 1 + ${#dir} ))
  if [[ -n $env ]]; then
    line1+=" ${_CHAOS_MAGENTA}(${env})${_CHAOS_RESET}"
    vis=$(( vis + 1 + 1 + ${#env} + 1 ))
  fi
  local fv rv
  if [[ -n $branch ]]; then
    line1+=" ${branch}${flags}"
    fv=$(_chaos_visible "$flags")
    vis=$(( vis + 1 + ${#branch} + ${#fv} ))
  fi
  rp=$(_chaos_time_since_commit)
  rv=$(_chaos_visible "$rp")
  pad=$(( ${COLUMNS:-$(tput cols 2>/dev/null || echo 80)} - vis - ${#rv} ))
  (( pad > 1 )) && line1+="$(printf '%*s' "$pad" '')"
  line1+="$rp"

  # line 2: failed-command marker, background-job count, prompt char
  (( ec != 0 )) && pre="${_CHAOS_RED}⏎${_CHAOS_RESET} "
  nj=$(jobs -p 2>/dev/null | wc -l | tr -d ' ')
  (( nj > 0 )) && pre+="${_CHAOS_YELLOW}⚙${nj}${_CHAOS_RESET} "
  if (( EUID == 0 )); then char="${_CHAOS_RED}#${_CHAOS_RESET}"
  elif [[ -n $branch ]]; then char="${_CHAOS_GREEN}±${_CHAOS_RESET}"
  else char="${_CHAOS_BLUE}❯${_CHAOS_RESET}"; fi

  PS1="${line1}
${pre}${char} "
}

PROMPT_COMMAND=_chaos_prompt
