if (( ! $+commands[zellij] )); then
  return
fi

autoload -Uz _describe

function _zellij_sessions() {
  local -a sessions
  sessions=("${(@f)$(zellij list-sessions --short 2>/dev/null)}")

  (( $#sessions )) || return 1
  _describe -t zellij-sessions 'zellij session' sessions "$@"
}

function _zellij_generate_completion() {
  zellij setup --generate-completion zsh 2>/dev/null \
    | sed \
      -e "s/'::session-name -- Name of the session to attach to:'/'::session-name -- Name of the session to attach to:_zellij_sessions'/" \
      -e "s/'::session-name -- Name of the session to watch:'/'::session-name -- Name of the session to watch:_zellij_sessions'/" \
      -e "s/'::target-session -- Name of target session:'/'::target-session -- Name of target session:_zellij_sessions'/" \
      -e 's/^(attach)$/\(attach|a\)/' \
      -e 's/^(watch)$/\(watch|w\)/' \
      -e 's/^(kill-session)$/\(kill-session|k\)/' \
      -e 's/^(delete-session)$/\(delete-session|d\)/'
}

# If the completion file doesn't exist yet, we need to autoload it and bind it
# to `zellij`. Otherwise, compinit will have already done that.
if [[ ! -f "$ZSH_CACHE_DIR/completions/_zellij" ]]; then
  typeset -g -A _comps
  autoload -Uz _zellij
  _comps[zellij]=_zellij
fi

command mkdir -p "$ZSH_CACHE_DIR/completions"
_zellij_generate_completion >| "$ZSH_CACHE_DIR/completions/_zellij" &|
