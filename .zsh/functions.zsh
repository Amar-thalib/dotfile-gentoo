# =========================================================
# Navigasi: zoxide (menggantikan cd)
# =========================================================
command -v zoxide >/dev/null && eval "$(zoxide init zsh --cmd cd)"

# =========================================================
# yazi: pindah ke folder terakhir saat keluar
# =========================================================
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# =========================================================
# ff: fastfetch dengan logo gambar (disesuaikan untuk Foot)
# =========================================================
ff() {
  local h=24
  local w=$((h*2))
  local img=~/.cache/ff-logo-$h.sixel
  [[ -f $img ]] || chafa -f sixel --size=${w}x${h} ~/Pictures/logo.jpg > "$img"
  clear
  cat "$img"
  printf '\033[%dA' "$h"
  fastfetch --logo-type none --pipe false | sed "s/^/\x1b[$((w+4))C/"
  printf '\033[%dB' "$((h-9))"
}
