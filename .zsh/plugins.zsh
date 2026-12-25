# =========================================================
# Plugin Zsh (Tanpa Oh My Zsh)
# =========================================================
PLUGIN_DIR="$HOME/.zsh/plugins"

# 1. Aktifkan sistem auto-completion Zsh
autoload -Uz compinit
compinit
zstyle ':completion::complete:*' use-cache 1

# 2. fzf-tab
[[ -f "$PLUGIN_DIR/fzf-tab/fzf-tab.plugin.zsh" ]] && source "$PLUGIN_DIR/fzf-tab/fzf-tab.plugin.zsh"

# 3. Autosuggestions & You-Should-Use
[[ -f "$PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$PLUGIN_DIR/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -f "$PLUGIN_DIR/zsh-you-should-use/you-should-use.plugin.zsh" ]] && source "$PLUGIN_DIR/zsh-you-should-use/you-should-use.plugin.zsh"

# 4. Pengganti plugin 'colored-man-pages'
export LESS_TERMCAP_mb=$'\e[1;32m'
export LESS_TERMCAP_md=$'\e[1;32m'
export LESS_TERMCAP_me=$'\e[0m'
export LESS_TERMCAP_se=$'\e[0m'
export LESS_TERMCAP_so=$'\e[01;33m'
export LESS_TERMCAP_ue=$'\e[0m'
export LESS_TERMCAP_us=$'\e[1;4;31m'

# 5. Pengganti plugin 'sudo' (tekan ESC dua kali)
sudo-command-line() {
  [[ -z $BUFFER ]] && LBUFFER="$(fc -ln -1)"
  if [[ $BUFFER == sudo\ * ]]; then
    LBUFFER="${LBUFFER#sudo }"
  else
    LBUFFER="sudo $LBUFFER"
  fi
}
zle -N sudo-command-line
bindkey "\e\e" sudo-command-line

# 6. Syntax Highlighting & History Substring Search
[[ -f "$PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$PLUGIN_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -f "$PLUGIN_DIR/zsh-history-substring-search/zsh-history-substring-search.zsh" ]] && source "$PLUGIN_DIR/zsh-history-substring-search/zsh-history-substring-search.zsh"
