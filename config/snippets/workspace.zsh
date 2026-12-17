ws() {
  local editor=${WS_EDITOR:-${VISUAL:-$EDITOR}}
  if [[ -z $editor ]]; then
    echo "ws: set WS_EDITOR, VISUAL, or EDITOR" >&2
    return 1
  fi

  if [[ -z $1 ]]; then
    echo "usage: ws <name> [path...]" >&2
    return 1
  fi

  local name=$1; shift
  local dir=~/.workspaces/$name
  mkdir -p $dir
  for p in "$@"; do
    ln -sfn ${p:a} $dir/${p:t}
  done
  ${=editor} $dir
}
