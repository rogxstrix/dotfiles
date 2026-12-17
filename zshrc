alias ls="eza --icons=auto --group-directories-first"
alias ll="eza -la --icons=auto --group-directories-first --git"
alias la="eza -a --icons=auto --group-directories-first"
alias lt="eza --tree --level=2 --icons=auto --group-directories-first"
alias bat="batcat"

# Arrow-key navigation for completions
zstyle ':completion:*' menu select

# Group completions by type with colored headers
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

# Colorize file completions (works alongside eza/Starship)
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

eval "$(starship init zsh)"

# Local bin environment (uv / pipx / etc.)
. "$HOME/.local/bin/env"

# fnm (Fast Node Manager) - switched from --shell bash to --shell zsh
FNM_PATH="$HOME/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="$FNM_PATH:$PATH"
  eval "$(fnm env --shell zsh)"
fi

# SDKMAN (Keep at the very bottom of ~/.zshrc)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
