# Niri, Umbriel & Noctalia — Ultramarine-first dotfiles

[![Ultramarine](https://img.shields.io/badge/Ultramarine-45-blue)](https://ultramarine-linux.org)
[![Niri](https://img.shields.io/badge/Niri-26.04-informational)](https://github.com/YaLTeR/niri)
[![Umbriel](https://img.shields.io/badge/Umbriel-1.0.0-informational)](https://docs.noctalia.dev/umbriel/)
[![Noctalia](https://img.shields.io/badge/Noctalia-v5.7.0-informational)](https://noctalia.dev)
[![GNU Stow](https://img.shields.io/badge/GNU%20Stow-managed-brightgreen)](https://www.gnu.org/software/stow/)

Configuration for Niri and Umbriel (alternative compositor sessions)
with the Noctalia shell and Luciole file manager, deployed with
GNU Stow. Tested on Ultramarine Linux 45; a Fedora + Terra path is
included below. No colour values, output names, or device specifics
are hardcoded in the tracked files.

## Machine-readable summary

```text
repo:      https://github.com/ashik-maybe/dotfiles-niri-noctalia.git
deploy:    clone to ~/dotfiles-niri, then `stow .` from inside it
versions:  niri 26.04, umbriel 1.0.0, noctalia v5.7.0, luciole 1.1.0 (Terra)
validate:  niri validate -c ~/.config/niri/config.kdl
           noctalia config validate ~/.config/noctalia/config.toml
           umbriel config validate
           luciole config validate ~/.config/luciole/config.toml
shell:     Noctalia (shared by both compositor sessions)
```

## Installation

### A. Ultramarine (tested path)

```sh
sudo dnf install -y git stow
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
sudo dnf install -y luciole   # optional file manager (Terra preconfigured)
```

### B. Fedora + Terra

```sh
sudo dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys
sudo dnf install -y git stow niri noctalia umbriel xdg-desktop-portal-umbriel luciole
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
```

If stow reports conflicts, move the reported stock files aside
(for example to `*.stock-bak`), then stow again. Caveats: the niri
session expects Ultramarine's distro files (`/etc/niri/config.kdl`
and `/usr/share/ultramarine-niri/*.kdl`); on stock Fedora those do
not exist yet, so add `spawn-at-startup "noctalia"` and the Noctalia
IPC binds yourself (see Documentation), or use the Umbriel session
only. Wallpaper paths point at `/usr/share/backgrounds/ultramarine-linux/`;
adjust `[wallpaper]` to your own images on other systems.

This repo configures **no greeter** — keep using whatever your
system ships (greetd/GDM/SDDM). `noctalia-greeter` is optional and
nothing here depends on it. Log out and back in, selecting Niri or
Umbriel, so the session starts with this configuration.

## Configuration

| File | Purpose |
|---|---|
| `.config/niri/config.kdl` | Niri overrides on top of Ultramarine's distro config |
| `.config/umbriel/config.toml` | Umbriel packaged stock config + local choices, commented catalog |
| `.config/noctalia/config.toml` | Shell, bar, theme, wallpaper, widgets, templates |
| `.config/noctalia/hooks/battery-threshold.sh` | Battery-low warning hook (`[hooks]`) |
| `.config/luciole/config.toml` | File manager preferences (recent-files history off) |
| `.local/share/luciole/scripts/` | Right-click context scripts for Luciole |

Notes:

- Stock keyboard shortcuts are not overridden in niri; Umbriel's
  bind set is aligned to Ultramarine's niri set.
- Tracked configs carry commented option catalogs: active lines are
  current values, commented lines are inactive documented options
  with defaults shown. Uncomment one change at a time, then validate.
- Generated files are not tracked (Noctalia renders
  `~/.config/niri/noctalia.kdl`, `~/.config/umbriel/noctalia.toml`,
  `~/.config/luciole/colors.toml` from the active palette).
- GUI settings take precedence over these files (Noctalia:
  `~/.local/state/noctalia/settings.toml`; Luciole:
  `~/.config/luciole/settings.toml`). Durable settings belong in
  the tracked files.
- File choosers on the niri session prefer Luciole via the tracked
  `~/.config/xdg-desktop-portal-portals.conf` (per-interface override
  of the distro's `gnome;gtk` defaults; delete the file to revert).
  The Umbriel session gets Luciole from the distro's own
  `umbriel-portals.conf`.
- Session restore on the niri session is the distro's nirinit
  (seeded at `~/.config/nirinit/config.toml`, currently skipping
  Steam); it is deliberately not tracked here.

<details>
<summary><strong>Guide for new users</strong></summary>

### First login

Pick **Niri** or **Umbriel** at your display manager. You get two
compositor sessions sharing one shell (bar, launcher, notifications,
lock screen, wallpaper): Niri's scrolling tiling, or Umbriel's
four layouts. Nothing else installs itself.

### Finding things

Click the launcher icon or press `Mod+Space` to search applications.
Move the pointer to the top-left corner (or press `Mod+O` in
Umbriel) for the overview, then click where you want to go. Press
`F4` once Luciole is installed for files.

Nothing here needs memorised shortcuts: click windows and bar icons,
and use the overview to move around. For the full default shortcut
list, see the [Ultramarine wiki](https://wiki.ultramarine-linux.org/en/usage/niri/).

### Tweaking safely

Edit the tracked file (it is a symlink into this clone): active
lines are current values, commented lines in the catalogs are
inactive options — change one thing at a time, save, then run the
matching validate command under Verification. Never edit
`/etc/niri/config.kdl` directly; overrides belong in
`~/.config/niri/config.kdl` below the includes, so distro updates
keep flowing in. Settings made in the Noctalia/Luciole GUIs are
stored separately and **win over** these files — if a change here
seems ignored, that file is why; put durable settings in the
tracked files.

</details>

## Verification

```sh
niri validate -c ~/.config/niri/config.kdl
noctalia config validate ~/.config/noctalia/config.toml
umbriel config validate
luciole config validate ~/.config/luciole/config.toml
```

Expected: all pass, no warnings. Skip any component you have not
installed.

## Updating and uninstalling

```sh
cd ~/dotfiles-niri && git pull   # update; stowed files follow the clone
stow -D .                        # remove the symlinks from $HOME
```

## Documentation

- [Ultramarine Niri wiki](https://wiki.ultramarine-linux.org/en/usage/niri/) — distro decisions and default keybinds
- [Niri documentation](https://niri-wm.github.io/niri/Getting-Started.html) — compositor configuration
- [Noctalia documentation](https://docs.noctalia.dev/noctalia/) — shell configuration and theming
- [Umbriel documentation](https://docs.noctalia.dev/umbriel/) — alternative compositor configuration
- [Luciole documentation](https://docs.noctalia.dev/luciole/) — file manager configuration

## License

No license is granted. These are personal configurations shared for
reference.
