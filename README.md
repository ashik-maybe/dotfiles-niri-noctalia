# dotfiles-niri-noctalia

[![Ultramarine](https://img.shields.io/badge/Ultramarine-45-blue)](https://ultramarine-linux.org)
[![Niri](https://img.shields.io/badge/Niri-26.04-informational)](https://github.com/YaLTeR/niri)
[![Noctalia](https://img.shields.io/badge/Noctalia-v5.7.0-informational)](https://noctalia.dev)
[![GNU Stow](https://img.shields.io/badge/GNU%20Stow-managed-brightgreen)](https://www.gnu.org/software/stow/)

Niri and Noctalia configuration for Ultramarine Linux, deployed with
GNU Stow, plus a small Luciole file-manager base config.

## Status

- **Niri + Noctalia:** deployed on an Ultramarine 45 VM (niri 26.04,
  noctalia v5.7.0). Stow deployment, palette regeneration, and reboot
  persistence have been verified.
- **Luciole:** base config is tracked in this repo; Luciole is not yet
  installed or deployed on the VM.

## Included files

| File | Purpose |
|---|---|
| `.config/niri/config.kdl` | Includes Ultramarine's distro config; local overrides below it |
| `.config/noctalia/config.toml` | Shell, bar, theme (builtin palette), wallpaper, widgets |
| `.config/luciole/config.toml` | Luciole base preferences |

`.gitignore` and `.stow-local-ignore` keep caches, generated files,
and repo-only files out of git and out of `$HOME` respectively.

Generated or app-managed files are deliberately not tracked:
`~/.config/niri/noctalia.kdl` (Noctalia palette template output),
`~/.local/state/noctalia/settings.toml` (Noctalia GUI overrides),
and Luciole's `settings.toml`/`colors.toml` (same directory as its
tracked base config).

## Requirements

- Ultramarine Linux 45 Niri image (niri and Noctalia preinstalled)
- `git` and GNU Stow: `sudo dnf install -y git stow`
- Optional: Luciole via Terra: `sudo dnf install -y luciole-nightly`

## Install

```sh
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
```

If the dry run reports conflicts (Ultramarine ships real files at
`~/.config/niri/config.kdl` and `~/.config/noctalia/config.toml`),
move the reported stock files aside first, then stow again:

```sh
mv ~/.config/niri/config.kdl ~/.config/niri/config.kdl.stock-bak
mv ~/.config/noctalia/config.toml ~/.config/noctalia/config.toml.stock-bak
stow .
```

Log out and back in so the session starts with this configuration.

## Verify

```sh
niri validate -c ~/.config/niri/config.kdl
noctalia config validate ~/.config/noctalia/config.toml
luciole config validate ~/.config/luciole/config.toml   # if Luciole is installed
```

Noctalia v5.7.0 prints one harmless warning for the stock config:
`shell.screenshot.copy_on_close: unknown setting`.

## Configuration

Changes are small, atomic commits. Stock keyboard shortcuts are not
overridden; distro/distro-packaged binds remain authoritative.

### Niri (`~/.config/niri/config.kdl`)

The file starts with Ultramarine's includes
(`/etc/niri/config.kdl`, then the optional generated
`noctalia.kdl`). Overrides below them:

- App-drawn window decorations (`prefer-no-csd false`)
- Focus-follows-mouse, without scrolling the view to focus
- Touchpad matched to a GNOME/mutter Synaptics setup: speed 0.3,
  adaptive acceleration, clickfinger, tap-to-click, disable-while-typing
  (including TrackPoint), natural and two-finger scrolling
- Firefox Picture-in-Picture opens floating, small, bottom-right
- Cursor hidden while typing

### Noctalia (`~/.config/noctalia/config.toml`)

- Builtin dark palette (`theme.source = "builtin"`)
- Activity tracking off: launcher `track_usage`, screen time,
  telemetry
- 12-hour clocks (`shell.time_format` and the clock widget)

The Settings GUI writes to
`~/.local/state/noctalia/settings.toml`, which takes precedence over
this file. Put durable settings in `config.toml`, not the GUI.

### Luciole (`~/.config/luciole/config.toml`)

- Recent-files history off (`remember_recent`, `show_recent`)
- Per-folder view/sort memory and preview in file dialogs on

As with Noctalia, Luciole's GUI writes `settings.toml` beside this
file, and those overrides win.

## Update / uninstall

```sh
cd ~/dotfiles-niri && git pull   # update; stowed files follow the clone
stow -D .                        # remove the symlinks from $HOME
```

## Caveats

Ultramarine-specific: the Niri config depends on
`/etc/niri/config.kdl` and `/usr/share/ultramarine-niri/*.kdl`, and
wallpaper paths point into `/usr/share/backgrounds/ultramarine-linux/`.
This repo does not yet vendor those distro files, so it is not a
drop-in config for vanilla Niri on another distro.

## Roadmap

- [x] Deploy and verify Niri + Noctalia on the VM
- [ ] Install Luciole on the VM, stow its config, enable Noctalia's Luciole template
- [ ] Add a screenshot after a visual pass
- [ ] Decide whether to vendor the distro Niri defaults for portability

## License

No license is granted. These are personal configurations shared for
reference.
