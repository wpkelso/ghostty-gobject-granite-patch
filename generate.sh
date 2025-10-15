#!/bin/bash
$(which translate-gir) --gir-dir /usr/share/gir-1.0 --gir-fixes-dir ./gir-fixes --bindings-dir ${HOME}/.local/share/zig-gobject/binding-overrides --extensions-dir ${HOME}/.local/share/zig-gobject/extensions --output-dir ./ Granite-7.0 Adw-1 xlib-2.0 GdkX11-4.0 GdkWayland-4.0 GExiv2-0.10 Rsvg-2.0 Xdp-1.0 XdpGtk4-1.0 Panel-1 Graphene-1.0 GObject-2.0 Gtk-4.0
