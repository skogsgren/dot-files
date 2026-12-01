#!/bin/sh

: "${XDG_RUNTIME_DIR:=/run/user/$(id -u)}"
export XDG_RUNTIME_DIR
export DBUS_SESSION_BUS_ADDRESS="unix:path=$XDG_RUNTIME_DIR/bus"
: "${XAUTHORITY:=$HOME/.Xauthority}"
export XAUTHORITY

unset SSH_AUTH_SOCK
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/openssh_agent"

export XDG_SESSION_TYPE=x11
export XDG_CURRENT_DESKTOP=i3
export XDG_SESSION_DESKTOP=i3

dbus-update-activation-environment --systemd \
        DISPLAY XAUTHORITY XDG_RUNTIME_DIR XDG_SESSION_TYPE \
        XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP SSH_AUTH_SOCK
systemctl --user import-environment DISPLAY XAUTHORITY XDG_RUNTIME_DIR \
        XDG_SESSION_TYPE XDG_CURRENT_DESKTOP XDG_SESSION_DESKTOP SSH_AUTH_SOCK

[ -f "$HOME/.Xresources" ] && xrdb -merge "$HOME/.Xresources"

kbd-toggle-init
xset -dpms s off
exec i3
