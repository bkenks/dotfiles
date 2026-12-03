nopad() {
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=0
  "$@"
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=default
}

alias fresh='nopad fresh'


# ── Quick Actions ──────────────────────
alias r='exec "$SHELL" -l'
alias c='clear'
alias cpt='pbcopy'
alias cpd='pwd | pbcopy'
alias lssh="lazyssh"
alias lg='lazygit'
alias econf='fresh ~/.config'
alias essh='fresh ~/.ssh'
alias h='gum filter < $HISTFILE --height 20'
# ── end Quick Actions ──────────────────


# ── DNS ──────────────────────
alias hosts='SUDO_EDITOR="codium --wait" sudo -e /etc/hosts'
# ── end DNS ──────────────────


# ── CLI Tools ──────────────────────
alias gk='gitkeeper'
alias peck="woodpecker-cli"
alias ghostty=/Applications/Ghostty.app/Contents/MacOS/ghostty
alias ap='ansible-playbook'
# ── end CLI Tools ──────────────────


alias m='mise'

alias mu='mise use'
alias mr='mise run'
alias mi='mise install'
alias ml='mise list'

alias ml-ov='mise list | ov --alternate-rows'

# ── Dotfiles ──────────────────────
alias md='mise dotfiles'
alias mda='mise dotfiles apply'
alias mdar='mise dotfiles apply && exec "$SHELL" -l'
# ── end Dotfiles ──────────────────


# ── Bootstrap ──────────────────────
alias mb='mise bootstrap'
alias mbp='mise bootstrap packages'

alias mbpug='mise bootstrap packages use -g'
alias mbpp='mise bootstrap packages prune'
# ── end Bootstrap ──────────────────