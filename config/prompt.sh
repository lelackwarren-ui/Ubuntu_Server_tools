# Prompt discret : utilisateur@serveur, repertoire et branche Git.
# Desactiver avec : export WTECH_SERVER_PROMPT=0
if [[ "${WTECH_SERVER_PROMPT:-1}" == "1" && $- == *i* ]]; then
  _wtech_server_prompt() {
    local branch=""
    if command -v git >/dev/null 2>&1; then
      branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
    fi
    if [[ -n "$branch" ]]; then
      PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\] \[\e[1;35m\]('$branch')\[\e[0m\]\$ '
    else
      PS1='\[\e[1;32m\]\u@\h\[\e[0m\]:\[\e[1;34m\]\w\[\e[0m\]\$ '
    fi
  }
  PROMPT_COMMAND="_wtech_server_prompt${PROMPT_COMMAND:+; $PROMPT_COMMAND}"
fi
