#!/bin/sh

[ -f "$HOME/.xinitrc.local" ] && . "$HOME/.xinitrc.local"

export PATH="$HOME/.local/bin:$PATH"
gentoo-pipewire-launcher &
exec dbus-run-session sh -c '/usr/bin/emacs-31 --daemon & exec i3'
