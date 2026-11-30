# eval-cache.zsh -- cache the output of slow `eval "$(tool init)"` style commands.
#
# Usage:
#   if zsh_eval_cache NAME COMMAND [ARGS...]; then source "$REPLY"; else eval "$(COMMAND ARGS...)"; fi
#
# The first call runs COMMAND and stores its output in
# ${XDG_CACHE_HOME:-~/.cache}/zsh-eval/NAME.zsh; later calls just return that path in $REPLY,
# so no process is spawned at all. The cache rebuilds itself whenever COMMAND's resolved binary
# (real path or mtime) or ARGS change -- e.g. after `brew upgrade` -- so it never goes stale.
#
# Only use this for commands whose output is static: it must not depend on $PATH, $PWD, the
# shell's PID, etc. (`brew shellenv` and `direnv hook zsh` qualify; `mise activate` and
# `fnm env` do not.) To force regeneration: rm -rf ~/.cache/zsh-eval
#
# Why: on this machine every exec of a non-Apple binary can cost 150-250ms the first time
# after an idle period (endpoint-security scanning), so each avoided process matters.
#
# The caller sources $REPLY itself so the init code runs at the same scope a plain
# `eval "$(...)"` would; on any failure the function returns 1 and the caller falls back.

zsh_eval_cache() {
  emulate -L zsh
  local name=$1 cmd=$2
  shift 2
  local bin=$cmd
  [[ $bin == /* ]] || bin=${commands[$cmd]}
  [[ -n $bin ]] || return 1
  local real=${bin:A}
  [[ -x $real ]] || return 1
  zmodload -F zsh/stat b:zstat 2>/dev/null || return 1
  local -a mtime
  zstat -A mtime +mtime -- $real 2>/dev/null || return 1
  local key="# zsh_eval_cache key: $real $mtime[1] $*"
  REPLY=${XDG_CACHE_HOME:-$HOME/.cache}/zsh-eval/$name.zsh
  local first
  if [[ -r $REPLY ]] && IFS= read -r first < $REPLY && [[ $first == $key ]]; then
    return 0
  fi
  local out
  out=$("$bin" "$@") || return 1
  [[ -n $out ]] || return 1
  [[ -d ${REPLY:h} ]] || mkdir -p -- ${REPLY:h} || return 1
  print -r -- "$key"$'\n'"$out" >| $REPLY.$$ && command mv -f -- $REPLY.$$ $REPLY || return 1
}
