# =========================================================
# Keybindings (Vi-Mode)
# =========================================================
bindkey -v
export KEYTIMEOUT=15

# Cari riwayat berdasarkan awalan dengan panah atas/bawah (mendukung Foot & vi-mode)
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OA' history-substring-search-up
bindkey '^[OB' history-substring-search-down
bindkey -M vicmd 'k' history-substring-search-up
bindkey -M vicmd 'j' history-substring-search-down

# Esc Esc untuk menambahkan sudo di depan perintah (mode insert & normal)
bindkey -M viins '\e\e' sudo-command-line
bindkey -M vicmd '\e\e' sudo-command-line
