# Strip kitty window padding while a command runs
nopad() {
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=0
  "$@"
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=default
}

_QPROMPT="You are a helpful, concise general assistant. Answer directly; no coding-agent behavior."

function q {
  mkdir -p ~/.qi
  (cd ~/.qi && claude -p --no-session-persistence \
    --system-prompt "$_QPROMPT Current local time: $(date '+%A %Y-%m-%d %H:%M %Z')." \
    --tools "WebSearch,WebFetch" --allowedTools "WebSearch,WebFetch" \
    -- "$*")
}
alias q='noglob q'

qi() {
  mkdir -p ~/.qi
  (cd ~/.qi && CLAUDE_CODE_SKIP_PROMPT_HISTORY=1 CLAUDE_CODE_DISABLE_AUTO_MEMORY=1 claude \
    --system-prompt "$_QPROMPT" --tools "WebSearch,WebFetch" \
    --strict-mcp-config --disable-slash-commands --model sonnet)
}

sshport() { ssh-keyscan -T 3 -p "$2" "$1" 2>/dev/null | grep -q . && echo true || echo false; }
