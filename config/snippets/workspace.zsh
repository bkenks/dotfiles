ws() {
  local name=$1; shift
  local dir=~/.workspaces/$name
  mkdir -p $dir
  for p in "$@"; do
    ln -sfn ${p:a} $dir/${p:t}
  done
  ${=WS_EDITOR:-${VISUAL:-${EDITOR:-fresh}}} $dir
}