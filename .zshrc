if command -v tmux >/dev/null 2>&1 && [[ -z "$TMUX" ]] && [[ -n "$WAYLAND_DISPLAY" ]]; then if [[ $(tmux ls 2>/dev/null | wc -l) -ge 4 ]]; then old=$(tmux ls -F '#{session_attached} #{session_created} #{session_name}' 2>/dev/null | awk '$1==0' | sort -k2n | head -1 | cut -d' ' -f3); [[ -n "$old" ]] && tmux kill-session -t "$old"; fi; exec tmux; fi
[[ -z "$NVIM" ]] && (( $(tput cols 2>/dev/null || echo 0) >= 90 )) && command -v fastfetch >/dev/null && fastfetch
# =========================================================
# Powerlevel10k instant prompt (harus paling atas sebelum output apapun)
# =========================================================
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# =========================================================
# Modular Config Files (disimpan di ~/.zsh/)
# =========================================================
ZSH_CUSTOM_DIR="$HOME/.zsh"

# Plugin Zsh (tanpa Oh My Zsh)
[[ -f "$ZSH_CUSTOM_DIR/plugins.zsh" ]] && source "$ZSH_CUSTOM_DIR/plugins.zsh"

# Prompt/theme (Powerlevel10k)
[[ -f "$ZSH_CUSTOM_DIR/prompt.zsh" ]] && source "$ZSH_CUSTOM_DIR/prompt.zsh"

# =========================================================
# History
# =========================================================
HISTFILE="$HOME/.zhistory"
HISTSIZE=10000
SAVEHIST=10000
setopt share_history hist_expire_dups_first hist_ignore_dups hist_verify

# Custom keybindings
[[ -f "$ZSH_CUSTOM_DIR/bindings.zsh" ]] && source "$ZSH_CUSTOM_DIR/bindings.zsh"

# fzf configuration
[[ -f "$ZSH_CUSTOM_DIR/fzf.zsh" ]] && source "$ZSH_CUSTOM_DIR/fzf.zsh"

# Aliases
[[ -f "$ZSH_CUSTOM_DIR/aliases.zsh" ]] && source "$ZSH_CUSTOM_DIR/aliases.zsh"

# Functions dan alat bantu (zoxide, yazi, ff)
[[ -f "$ZSH_CUSTOM_DIR/functions.zsh" ]] && source "$ZSH_CUSTOM_DIR/functions.zsh"

# =========================================================
# User Custom Configurations (khusus Gentoo/Sway)
# =========================================================
[[ -f "$ZSH_CUSTOM_DIR/local.zsh" ]] && source "$ZSH_CUSTOM_DIR/local.zsh"

# Konfigurasi Powerlevel10k
[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"



# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
