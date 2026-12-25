<img width="1895" height="1035" alt="image" src="https://github.com/user-attachments/assets/fb1c8998-855f-450b-8e71-c1c2a7786bd4" />

# dotfile-gentoo

My Gentoo Linux configuration: SwayFX on Wayland, foot, tmux, zsh and Neovim.

## System

| Component | Used |
|---|---|
| OS | [Gentoo Linux](https://www.gentoo.org/), release 2.18 |
| Init | OpenRC |
| Kernel | `sys-kernel/gentoo-kernel-bin` |
| GPU | AMD (`amdgpu radeonsi`) |
| Window manager | SwayFX |
| Bar / launcher | Waybar / Rofi |
| Terminal / multiplexer | foot / tmux |
| Shell / prompt | zsh / Powerlevel10k |
| Editor | Neovim |
| Files | Thunar, Yazi |
| Browser | Brave |

## Sources

- [Gentoo downloads](https://www.gentoo.org/downloads/)
- [Gentoo AMD64 Handbook](https://wiki.gentoo.org/wiki/Handbook:AMD64)
- [OpenRC](https://github.com/OpenRC/openrc)
- [SwayFX](https://github.com/WillPower3309/swayfx)
- [GURU overlay](https://wiki.gentoo.org/wiki/Project:GURU)
- [Brave overlay](https://gitlab.com/jason.oliveira/brave-overlay)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [Sway](https://github.com/swaywm/sway) and [wlroots](https://gitlab.freedesktop.org/wlroots/wlroots)
- [SceneFX](https://github.com/wlrfx/scenefx)
- [Waybar](https://github.com/Alexays/Waybar)
- [Rofi](https://github.com/davatorium/rofi)
- [foot](https://codeberg.org/dnkl/foot)
- [tmux](https://github.com/tmux/tmux)
- [Zsh](https://www.zsh.org/)
- [Neovim](https://neovim.io/)
- [fastfetch](https://github.com/fastfetch-cli/fastfetch)
- [Yazi](https://github.com/sxyazi/yazi)
- [fzf](https://github.com/junegunn/fzf)
- [zoxide](https://github.com/ajeetdsouza/zoxide)
- [eza](https://github.com/eza-community/eza)
- [bat](https://github.com/sharkdp/bat)
- [fd](https://github.com/sharkdp/fd)
- [jq](https://github.com/jqlang/jq)
- [btop](https://github.com/aristocratos/btop)
- [htop](https://github.com/htop-dev/htop)
- [grim](https://gitlab.freedesktop.org/emersion/grim) and [slurp](https://github.com/emersion/slurp)
- [wl-clipboard](https://github.com/bugaevc/wl-clipboard)
- [swaybg](https://github.com/swaywm/swaybg), [swayidle](https://github.com/swaywm/swayidle) and [swaylock](https://github.com/swaywm/swaylock)
- [brightnessctl](https://github.com/Hummer12007/brightnessctl)
- [playerctl](https://github.com/altdesktop/playerctl)
- [PipeWire](https://pipewire.org/) and [WirePlumber](https://gitlab.freedesktop.org/pipewire/wireplumber)
- [bluetui](https://github.com/pythops/bluetui)
- [Thunar](https://gitlab.xfce.org/xfce/thunar)
- [Brave](https://brave.com/)
- [fzf-tab](https://github.com/Aloxaf/fzf-tab)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)
- [zsh-history-substring-search](https://github.com/zsh-users/zsh-history-substring-search)
- [zsh-you-should-use](https://github.com/MichaelAquilina/zsh-you-should-use)
- [TPM](https://github.com/tmux-plugins/tpm)
- [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator)
- [tmux-power](https://github.com/wfxr/tmux-power)
- [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect)
- [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum)

## Requirements

- An installed Gentoo system (follow the Handbook) with a regular user and `sudo`
- Internet connection
- `git` and `eselect-repository`
- The full package list is in [`var/lib/portage/world`](var/lib/portage/world)
- Also used by the config: `gnome-base/gnome-keyring`, `media-fonts/jetbrains-mono`, and a Nerd Font for the prompt icons

## Installation

### 1. Clone

```bash
sudo emerge --ask dev-vcs/git app-eselect/eselect-repository
git clone https://github.com/Amar-thalib/dotfile-gentoo.git ~/dotfile-gentoo
cd ~/dotfile-gentoo
```

### 2. Add overlays

```bash
sudo eselect repository enable guru
sudo eselect repository add brave-overlay git https://gitlab.com/jason.oliveira/brave-overlay.git
sudo emaint sync --all
```

### 3. Portage settings

Review `etc/portage/make.conf` and adapt `MAKEOPTS` and `VIDEO_CARDS` to your hardware. Do not copy it blindly.

```bash
sudo cp --recursive etc/portage/{package.use,package.accept_keywords,package.license,package.mask} /etc/portage/
```

### 4. Install packages

```bash
sudo emerge --ask --verbose --noreplace $(cat var/lib/portage/world) gnome-base/gnome-keyring media-fonts/jetbrains-mono
```

### 5. Enable services

```bash
for service in dbus seatd NetworkManager bluetooth; do sudo rc-update add "$service" default; done
sudo usermod --append --groups seat,video,audio "$USER"
```

Reboot afterwards.

### 6. Shell and tmux plugins

```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ~/powerlevel10k
git clone --depth=1 https://github.com/tmux-plugins/tpm.git ~/.tmux/plugins/tpm
```

### 7. Create symlinks

Existing files are renamed to `.bak`.

```bash
mkdir --parents ~/.config
cd ~/dotfile-gentoo
for f in .config/{nvim,sway,foot,fastfetch,waybar,rofi} .zsh .tmux.conf .zshrc .zshenv .zprofile .p10k.zsh; do
  [ -e "$f" ] || continue
  [ -e ~/"$f" ] && [ ! -L ~/"$f" ] && mv ~/"$f" ~/"$f.bak"
  ln --symbolic --force --no-dereference "$PWD/$f" ~/"$f"
done
```

### 8. Finish

```bash
chsh --shell /bin/zsh
```

Log in again and start Sway. Inside tmux, press `Ctrl+a` then `Shift+i` to install the tmux plugins.

## Adjust before use

In `.config/sway/config`:

- Replace `/home/gentoo` with your home directory.
- Put your own wallpaper at `~/Pictures/wallpaper.png` (not included).
- Change the output names `eDP-1` and `HDMI-A-1` to match `swaymsg -t get_outputs`.

## Keybindings

| Keys | Action |
|---|---|
| `Super+t` | Terminal |
| `Super+Space` | App launcher |
| `Super+b` | Browser |
| `Super+f` | File manager |
| `Super+q` | Close window |
| `Super+h/j/k/l` | Move focus |
| `Super+r` | Resize mode |
| `Print` | Screenshot area to clipboard |
| `Shift+Print` | Screenshot screen to clipboard |

## License

[MIT](LICENSE)
