# Omarchy

Stow-style packages for Omarchy (Hyprland on Arch), mirroring the layout of `all/`, `mac/` and `arch/`.
Nothing here is stowed by default: link the packages you want.

```sh
cd ~/dev/dotfiles/omarchy
./link.sh bash mise bin zsh      # GNU stow equivalent, relative symlinks into $HOME
./link.sh --unlink bash mise bin zsh
```

GNU stow 2.4.1 is installed now; `link.sh` stays as a dependency-free equivalent. To hand the job back
to stow, unlink first so stow does not see conflicts:

```sh
./link.sh --unlink bash mise bin zsh
stow -t ~ bash mise bin zsh     # from this folder
```

| Package | Lands in | What it is |
| --- | --- | --- |
| `bash` | `~/.bashrc` | Omarchy's stub bashrc plus two machine-level exports: the DOCKER_HOST fallback (Docker daemon when it answers, otherwise the rootless Podman socket) and `SHARP_IGNORE_GLOBAL_LIBVIPS=1` (Arch's vips otherwise forces a source build of sharp). |
| `mise` | `~/.config/mise/config.toml` | Toolchain pins: node 22.23.4 (Tomatillo's `.node-version`, also the Cloudflare Pages v3 default) and pnpm 11.25.0. |
| `bin` | `~/.local/bin` | `wt` (sibling worktrees), `tom-wt` (shortcut) and `tom-sb` (Supabase stack). |
| `zsh` | `~/.zshrc`, `~/.config/zsh` | zap + starship zsh config. Not the active shell yet; see below. |
| `keyd` | `/etc/keyd/default.conf` | Root-only, installed by `keyd/install.sh`, not by `link.sh`. |

## Karabiner parity (caps lock, alt/super)

`keyd/etc/keyd/default.conf` mirrors the macOS rules in `mac/karabiner`:

```sh
# caps lock: tap = Escape, hold = Control   (Karabiner "to_if_alone")
# left alt <-> left super                     (Karabiner left_command <-> left_option)
```

```sh
./keyd/install.sh     # pacman -S keyd, install config, systemctl enable --now keyd
sudo keyd monitor     # verify
```

Why keyd and not the `arch/zsh` approach (`setxkbmap` + `xcape`): those are X11-only and Hyprland is
Wayland-only. keyd works at the evdev layer, so it applies everywhere, including TTYs.

Fallback without root: put `kb_options = "altwin:swap_lalt_lwin,caps:escape"` in `~/.config/hypr/input.lua`.
That gets Alt/Super swapped and caps to Escape, but loses "hold caps = Control".

## zsh

zsh 5.9.2 is installed but bash is still the login shell. No plugin manager: zap is not wanted here,
so the config is plain zsh plus starship, mise, zoxide and fzf's Ctrl-R/Ctrl-T/Alt-C bindings.

```sh
chsh -s /usr/bin/zsh        # then log out and back in
```

The config is deliberately lean and mise-first: no `nvm` lazy-loading (mise pins node per repo) and no
`setxkbmap`/`xset` lines (keyd and Hyprland own the keyboard). `arch/zsh` stays the reference for
anything missed here. `fzf`'s key-bindings are only sourced when stdin is a terminal: it snapshots and
restores every shell option, and restoring `zle` errors in a shell without one (agents, `zsh -ic`).

## Not managed here

Omarchy rewrites these on theme change or update, so they stay out of the repo:
`~/.config/hypr/*`, `~/.config/omarchy/*`, `~/.config/starship.toml`, `~/.config/alacritty`,
`~/.config/ghostty`, theme wallpapers.

Podman socket (one-time, no sudo): `systemctl --user enable --now podman.socket`.
