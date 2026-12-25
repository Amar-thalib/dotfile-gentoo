export MOZ_ENABLE_WAYLAND=1
# Setup XDG_RUNTIME_DIR
if [[ -z "$XDG_RUNTIME_DIR" ]]; then
    export XDG_RUNTIME_DIR="/tmp/$(id -u)-runtime-dir"
    if [[ ! -d "$XDG_RUNTIME_DIR" ]]; then
        mkdir "$XDG_RUNTIME_DIR"
        chmod 0700 "$XDG_RUNTIME_DIR"
    fi
fi

# Seatd backend untuk Wayland/Sway
export LIBSEAT_BACKEND=seatd

# Added by Toolbox App
export PATH="$PATH:$HOME/.local/share/JetBrains/Toolbox/scripts"

# Auto-start Sway di tty1
if [[ -z "$WAYLAND_DISPLAY" ]] && [[ "$(tty)" == "/dev/tty1" ]]; then
    exec dbus-run-session sway
fi
