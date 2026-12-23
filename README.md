# kak-dotfiles

my Kakoune dotfiles

## installation

clone the repository as `~/.config/kak`. then, open Kakoune, run `bundle-install`, wait for the installation to end, and restart Kakoune.

some other plugins do have extra files:

- `kakoune-lsp` requires [`cargo`](https://www.rust-lang.org/learn/get-started)
- `Encapsul8` has [`jq`](https://github.com/jqlang/jq) as an optional, but I recommend it
- the linter for shell expansions and the `kakoune-shellcheck` plugin requires, well, [shellcheck](https://www.shellcheck.net/) (though, it's currently not working)
- the system copy/paste bindings in Wayland require `wl-copy`/`wl-paste`
- `kakoune-filetree` requires `tree` and `perl`
- many of the language configurations require the respective programs; read each language configuration file to know
