# Strip kitty window padding while a command runs
nopad() {
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=0
  "$@"
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=default
}

commit() {
  
}