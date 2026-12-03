nopad() {
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=0
  "$@"
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=default
}

alias fresh='nopad fresh'


# ── Quick Actions ──────────────────────
alias r='exec "$SHELL" -l'
alias c='clear'
alias h='gum filter < $HISTFILE --height 20'

alias econf='fresh ~/.config'
alias essh='fresh ~/.ssh'

alias hosts='SUDO_EDITOR="codium --wait" sudo -e /etc/hosts'
# ── end Quick Actions ──────────────────


# ── CLI Tools ──────────────────────
alias lssh="lazyssh"
alias lg='lazygit'
alias gk='gitkeeper'
alias peck="woodpecker-cli"
alias ghostty=/Applications/Ghostty.app/Contents/MacOS/ghostty

alias clgen='export CLAUDE_CONFIG_DIR=~/.config/kclaude/general && echo "Claude Profile: General\n"'
alias cldef='unset CLAUDE_CONFIG_DIR && echo "Claude Profile: Default\n"'

alias m='mise'
alias md='mise dotfiles'
alias mda='mise dotfiles apply'
alias mdar='mise dotfiles apply && exec "$SHELL" -l'
alias mb='mise bootstrap'
alias mbp='mise bootstrap packages'

alias mbpug='mise bootstrap packages use -g'
alias mbpp='mise bootstrap packages prune'
# ── end CLI Tools ──────────────────