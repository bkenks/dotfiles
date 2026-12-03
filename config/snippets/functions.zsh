# Strip kitty window padding while a command runs
nopad() {
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=0
  "$@"
  [[ -n $KITTY_WINDOW_ID ]] && kitten @ set-spacing padding=default
}

_QPROMPT="You are a helpful, concise general assistant. Answer directly; no coding-agent behavior."

# One-shot: prints the answer and exits, nothing saved
q() {
  (cd "$(mktemp -d)" && claude -p --no-session-persistence \
    --system-prompt "$_QPROMPT" --tools "" "$*")
}

# Interactive: lets you ask follow-ups, still not saved
qi() {
  (cd "$(mktemp -d)" && CLAUDE_CODE_SKIP_PROMPT_HISTORY=1 claude \
    --system-prompt "$_QPROMPT" --tools "WebSearch,WebFetch" \
    --strict-mcp-config --disable-slash-commands --model sonnet)
}