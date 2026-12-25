#!/usr/bin/env bash

# Versi tanpa zscroll: tampilkan judul - artis, dipotong 30 karakter
while :; do
  playerctl metadata --format '{{title}} - {{artist}}' 2>/dev/null | cut -c1-30
  sleep 1
done
