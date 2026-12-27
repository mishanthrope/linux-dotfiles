[ -f ~/.bashrc ] && . ~/.bashrc

export PATH="$HOME/.local/bin:$PATH"
export EDITOR=nano
export VISUAL=nano

# start niri after login on tty1 only
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec niri-session -l
fi
