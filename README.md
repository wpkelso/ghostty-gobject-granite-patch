# ghostty-gobject-granite-patch

Patch and GIR bindings to use [Granite-7's](https://github.com/elementary/granite) stylesheet with [ghostty's](https://ghostty.org) gtk frontend.
Unless your file structure matches mine (unlikely), you'll need to modify `granite.patch` line 13 to point to wherever your local version of this repo is.

Requires a version of Granite compiled _with_ the `-Dgtk_stylesheet=true_` meson flag set.

## Requirements

- [zig-gobject](https://github.com/ianprime0509/zig-gobject)
- ghostty
- libgranite-7 >= 7.7.0
