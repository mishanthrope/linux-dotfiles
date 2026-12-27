[ -f $HOME/.bashrc ] && . $HOME/.bashrc

# runtime dir: pam_rundir sets it when logging in via greetd,
# this is the fallback for plain console logins
if [ -z "$XDG_RUNTIME_DIR" ]; then
    export XDG_RUNTIME_DIR="/tmp/$(id -u)-runtime-dir"
    mkdir -pm 0700 "$XDG_RUNTIME_DIR"
fi

export PATH="$HOME/.local/bin:$PATH"
export EDITOR=nano
export VISUAL=nano

# start niri after login on tty1 only (tty2-6 stay plain consoles for rescue)
if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec dbus-run-session niri
fi
