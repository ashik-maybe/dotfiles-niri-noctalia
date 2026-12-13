# dotfiles-niri-noctalia

[![Ultramarine](https://img.shields.io/badge/Ultramarine-45-blue)](https://ultramarine-linux.org)
[![Niri](https://img.shields.io/badge/Niri-26.04-informational)](https://github.com/YaLTeR/niri)
[![Umbriel](https://img.shields.io/badge/Umbriel-1.0.0-informational)](https://docs.noctalia.dev/umbriel/)
[![Noctalia](https://img.shields.io/badge/Noctalia-v5.7.0-informational)](https://noctalia.dev)
[![GNU Stow](https://img.shields.io/badge/GNU%20Stow-managed-brightgreen)](https://www.gnu.org/software/stow/)

Configuration for Niri and Umbriel (alternative compositor sessions)
with the Noctalia shell and Luciole file manager, deployed with
GNU Stow. Tested on Ultramarine Linux 45; a Fedora + Terra path is
included below.

## Machine-readable summary

```text
repo:      https://github.com/ashik-maybe/dotfiles-niri-noctalia.git
deploy:    clone to ~/dotfiles-niri, then `stow .` from inside it
versions:  niri 26.04, umbriel 1.0.0, noctalia v5.7.0, luciole nightly (Terra)
validate:  niri validate -c ~/.config/niri/config.kdl
           noctalia config validate ~/.config/noctalia/config.toml
           umbriel config validate
           luciole config validate ~/.config/luciole/config.toml
shell:     Noctalia (shared by both compositor sessions)
```

## Configuration

| File | Purpose |
|---|---|
| `.config/niri/config.kdl` | Niri overrides on top of Ultramarine's distro config |
| `.config/umbriel/config.toml` | Umbriel packaged stock config + local choices, commented catalog |
| `.config/noctalia/config.toml` | Shell, bar, theme, wallpaper, widgets, templates |
| `.config/luciole/config.toml` | File manager preferences (recent-files history off) |

Notes:

- Stock keyboard shortcuts are not overridden in either compositor;
  Umbriel's bind set is aligned to Ultramarine's niri set.
- Generated files are not tracked: Noctalia renders
  `~/.config/niri/noctalia.kdl`, `~/.config/umbriel/noctalia.toml`
  and `~/.config/luciole/colors.toml` from the active palette.
- GUI settings take precedence over these files (Noctalia:
  `~/.local/state/noctalia/settings.toml`; Luciole:
  `~/.config/luciole/settings.toml`). Durable settings belong in
  the tracked files.
- Tracked configs contain commented option catalogs: active lines
  are current values, commented lines are inactive documented
  options with defaults shown. Uncomment to tweak; re-validate after.

Current local choices, briefly: app-drawn window decorations on
niri (`prefer-no-csd false`, borders drawn around windows) and on
Umbriel (`prefer_no_csd=false` + Umbriel title bars as fallback);
focus-follows-pointer on both; GNOME-matched touchpad feel on niri,
native Umbriel gestures/edge-resize on Umbriel; Noctalia builtin
dark palette, activity tracking off, offline mode, 12-hour clocks;
Firefox Picture-in-Picture floats bottom-right without stealing focus.

## Installation

### A. Ultramarine (tested path)

```sh
sudo dnf install -y git stow
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
```

If the dry run reports conflicts, move the reported stock files
aside first (for example to `*.stock-bak`), then stow again:

```sh
mv ~/.config/niri/config.kdl ~/.config/niri/config.kdl.stock-bak
mv ~/.config/noctalia/config.toml ~/.config/noctalia/config.toml.stock-bak
stow .
```

Optional Luciole file manager (Terra is preconfigured on the
Ultramarine Niri image):

```sh
sudo dnf install -y luciole-nightly
```

### B. Fedora + Terra

```sh
sudo dnf install --nogpgcheck --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' terra-release terra-gpg-keys
sudo dnf install -y git stow niri noctalia umbriel xdg-desktop-portal-umbriel luciole-nightly
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
```

Caveats for the Fedora path:

- The **Umbriel** session is self-contained: pick it in your display
  manager and it autostarts Noctalia from this config.
- The **niri** session expects Ultramarine's distro files
  (`/etc/niri/config.kdl` with Ultramarine's trailing includes, and
  `/usr/share/ultramarine-niri/*.kdl` for binds/spawn). On stock
  Fedora those includes/binds do not exist yet — add
  `spawn-at-startup "noctalia"` and the Noctalia IPC binds yourself
  (see Documentation), or use Umbriel.
- Wallpaper paths in the Noctalia config point at
  `/usr/share/backgrounds/ultramarine-linux/`; adjust `[wallpaper]`
  to your own images on non-Ultramarine systems.

### Greeter

This repo configures **no greeter**. Keep using whatever your system
ships (greetd/GDM/SDDM). `noctalia-greeter` is optional and only
needed if you want the login screen theme-synced with Noctalia;
nothing here depends on it.

Log out and back in (selecting Niri or Umbriel) so the session
starts with this configuration.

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
