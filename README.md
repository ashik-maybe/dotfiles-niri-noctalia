# dotfiles-niri-noctalia

[![Ultramarine](https://img.shields.io/badge/Ultramarine-45-blue)](https://ultramarine-linux.org)
[![Niri](https://img.shields.io/badge/Niri-26.04-informational)](https://github.com/YaLTeR/niri)
[![Noctalia](https://img.shields.io/badge/Noctalia-v5.7.0-informational)](https://noctalia.dev)
[![GNU Stow](https://img.shields.io/badge/GNU%20Stow-managed-brightgreen)](https://www.gnu.org/software/stow/)

Configuration for Niri and Noctalia on Ultramarine Linux, deployed
with GNU Stow. A Luciole file-manager base config is also included.

## Configuration

| File | Contents |
|---|---|
| `.config/niri/config.kdl` | Ultramarine distro includes, then local overrides (below) |
| `.config/noctalia/config.toml` | Shell, bar, theme, wallpaper, widgets |
| `.config/luciole/config.toml` | Luciole base preferences |
| `.config/umbriel/config.toml` | Umbriel compositor (alternative session), packaged stock + commented catalog |
| `.config/autostart/geoclue-demo-agent.desktop` | Masks the geoclue demo agent autostart entry |

**Niri overrides** (stock keyboard shortcuts are not overridden):

- Window decorations drawn by applications (`prefer-no-csd false`)
- Focus follows the pointer without scrolling the view to focus
- Pointer warps into newly focused windows (`warp-mouse-to-focus`)
- Touchpad: speed 0.3, adaptive acceleration, clickfinger,
  tap-to-click, disable-while-typing (including pointing sticks),
  natural and two-finger scrolling
- Firefox Picture-in-Picture opens floating at the bottom-right
  without stealing focus
- Cursor hidden while typing

**Noctalia:**

- Builtin dark palette (`theme.source = "builtin"`), including the Luciole template
- Activity tracking off: launcher usage history, screen time, telemetry
- Offline mode on (no background HTTP fetches)
- 12-hour clocks (`shell.time_format` and the clock widget)
- Apps launched from the shell run as systemd user services, so they
  survive a shell restart

**Luciole:**

- Recent-files history off (`remember_recent`, `show_recent`)
- Per-folder view/sort memory and preview in file dialogs on
- Timestamps in 12-hour format

Generated and app-managed files are not tracked: Noctalia generates
`~/.config/niri/noctalia.kdl` from the palette (niri includes it
optionally), and both shells keep GUI overrides in untracked
`settings.toml` files that take precedence over the tracked configs
listed above. Durable settings belong in the tracked files.

The tracked configs also contain commented option catalogs:
active lines are the current values, commented lines are inactive
documented options that can be uncommented to tweak.

## Requirements

- Ultramarine Linux 45, Niri image (niri and Noctalia preinstalled)
- `git` and GNU Stow: `sudo dnf install -y git stow`
- Optional: Luciole via Terra: `sudo dnf install -y luciole-nightly`

## Installation

```sh
git clone https://github.com/ashik-maybe/dotfiles-niri-noctalia.git ~/dotfiles-niri
cd ~/dotfiles-niri
stow -n -v .   # dry run
stow .
```

If the dry run reports conflicts, move the reported stock files
aside first (for example to `*.stock-bak`), then run `stow .` again.
Log out and back in so the session starts with this configuration.

## Verification

```sh
niri validate -c ~/.config/niri/config.kdl
noctalia config validate ~/.config/noctalia/config.toml
umbriel config validate                                # if Umbriel is installed
luciole config validate ~/.config/luciole/config.toml   # if Luciole is installed
```

Or run `./validate.sh` from the clone to check every deployed
config in one pass (missing optional components are skipped).
All should pass with no warnings.

## Updating and uninstalling

```sh
cd ~/dotfiles-niri && git pull   # update; stowed files follow the clone
stow -D .                        # remove the symlinks from $HOME
```

## Input parity

Touchpad and mouse behaviour is configured natively in each
compositor (no shared values are forced across them):

| Concern | Niri | Umbriel |
|---|---|---|
| Focus follows pointer | `focus-follows-mouse` (0% scroll) + warp-to-focus | `sloppy` focus, 0.0 max scroll, 500 ms hover-raise delay |
| Touchpad | Tap, dwt/dwtp, tap-button-map, two-finger scroll, speed 0.3 adaptive, clickfinger, disabled on external mouse | Tap, tap-button-map, `drag_lock="timeout"`, two-finger scroll, disabled on external mouse, device-default sensitivity |
| Gestures | Built-in 3-finger columns/workspaces, 4-finger overview | 3-finger workspaces; 4-finger all directions remapped to overview/spread |
| Mouse resize | `Mod`+right-drag (+ double-click edges) | Modifier-free edge/gap drag (`tiled_edge_resize`) |
| Keybinds | Ultramarine stock, untouched | Aligned to the Ultramarine set |

Window decorations: niri relies on application-drawn decorations
(`prefer-no-csd false`); Umbriel additionally falls back to its own
title bars for apps with no decoration preference.

Known gaps: neither compositor synthesizes scroll momentum;
"center all visible columns" and the screen-reader toggle exist
only on niri. Sensitivity values are starting points to feel-test
per machine.

## Notes

- **Session restore disabled.** Ultramarine's `nirinit` session
  manager is masked by the tracked symlink
  `.config/systemd/user/nirinit.service -> /dev/null`, so logins
  start clean instead of reopening the previous session's windows.

- **Ultramarine-specific.** The Niri config includes
  `/etc/niri/config.kdl` and `/usr/share/ultramarine-niri/*.kdl`, and
  wallpaper paths point into `/usr/share/backgrounds/ultramarine-linux/`.
  Those distro files are not vendored in this repo.
- Tested with niri 26.04 and Noctalia v5.7.0 on Ultramarine 45.

## Documentation

Primary sources for the configuration in this repo:

- [Ultramarine Niri wiki](https://wiki.ultramarine-linux.org/en/usage/niri/) — distro decisions
- [Niri documentation](https://niri-wm.github.io/niri/Getting-Started.html) — compositor configuration
- [Noctalia documentation](https://docs.noctalia.dev/noctalia/) — shell configuration and theming
- [Luciole documentation](https://docs.noctalia.dev/luciole/) — file manager configuration
- [Umbriel documentation](https://docs.noctalia.dev/umbriel/) — alternative compositor configuration

## License

No license is granted. These are personal configurations shared for
reference.
