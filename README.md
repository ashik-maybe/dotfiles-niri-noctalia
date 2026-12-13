# Niri, Umbriel & Noctalia — Ultramarine-first dotfiles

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
versions:  niri 26.04, umbriel 1.0.0, noctalia v5.7.0, luciole 1.1.0 (Terra)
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
| `.config/noctalia/hooks/battery-threshold.sh` | Battery-low warning hook (`[hooks]`) |
| `.config/luciole/config.toml` | File manager preferences (recent-files history off) |
| `.local/share/luciole/scripts/` | Right-click context scripts for Luciole |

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
Umbriel (`prefer_no_csd=false`, Umbriel title bar off, tab bar only
on multi-tab columns, reveal/squash/pulse effects on);
focus-follows-pointer on both; GNOME-matched touchpad feel on niri,
native Umbriel gestures/edge-resize on Umbriel; Noctalia builtin
dark palette, activity tracking off, offline mode, 12-hour clocks
with `d/m/y` dates, battery-low warning hook and media pause on
lock, privacy indicator and `/ssh` launcher entry; niri's
recent-windows switcher opens instantly; Firefox Picture-in-Picture
floats bottom-right without stealing focus. Luciole gets 18
right-click context scripts (renames, archives, checksums + verify,
image/PDF helpers, size report); its native Open Terminal is `F4`.

<details>
<summary><strong>Guide for new users</strong> — what this setup is, how to move around, and how to tweak safely</summary>

### What you get

Two compositor sessions (pick at login) sharing one shell:

- **Niri** — scrolling tiling: windows sit side-by-side in columns
  that slide horizontally; workspaces stack vertically.
- **Umbriel** — alternative compositor with four layouts
  (scrolling by default); apps draw their own decorations (Umbriel
  title bar off).
- **Noctalia** — bottom bar, launcher, control center,
  notifications, lock screen, wallpaper and theming for both.
- **Luciole** — optional file manager (see Installation).

Nothing here needs memorised shortcuts to use: click windows and
bar icons, or press `Mod+Space` / move the pointer to the top-left
corner for the overview, then click where you want to go.

### Moving around

- **Launcher:** `Mod+Space` (or click the launcher icon) — type to search apps.
- **Overview:** `Alt+Space`, `Mod+O`, four-finger swipe up, or the
  top-left hot corner — click a window or workspace to jump there.
- **Workspaces:** `Mod+1`–`9`, `Mod+Scroll`, or three-finger swipe up/down.
- **Windows:** click to focus (focus also follows the pointer),
  drag with `Mod` + left button to move, `Mod` + right button to
  resize; double-click a window edge resets its width/height.
  Close buttons are drawn by the apps themselves.
- **Floating:** `Mod+V` toggles floating; `Mod+R` cycles widths;
  `Mod+F` maximizes the column, `Mod+Shift+F` fullscreen.
- Full default shortcut list: [Ultramarine wiki](https://wiki.ultramarine-linux.org/en/usage/niri/).

### Touchpad and mouse gestures

| Gesture | Niri | Umbriel |
|---|---|---|
| 3-finger swipe ↔ | scroll columns | switch workspace / scroll strip |
| 3-finger swipe ↕ | switch workspace | switch workspace |
| 4-finger swipe ↑↓ | overview | overview / spread overview |
| 4-finger swipe ←→ | — (system) | overview / spread overview |
| Top-left corner dwell | overview | overview |
| Drag window | `Mod` + left-drag (right-click mid-drag toggles floating) | `Mod` + drag, or drag the app's headerbar |
| Resize | `Mod` + right-drag, double-click edges | drag edges/corners, incl. tiled edges without a modifier |
| Scroll wheel + `Mod` | switch workspaces / columns | switch workspaces / columns |

Touchpad basics on both: tap to click, two-finger tap = right-click,
three-finger tap = middle-click, two-finger scrolling. The pad is
ignored while typing, and while an external mouse is connected.

### Tweaking safely

1. Open the tracked config (e.g. `~/.config/niri/config.kdl`).
   Active lines are current values; commented lines in the catalogs
   are inactive documented options — uncomment one at a time.
2. Save (both compositors reload live), then run the matching
   validate command from Verification. Fix errors before adding more.
3. Settings made in the Noctalia/Luciole GUIs are stored in separate
   `settings.toml` files that **win over** these files. If a change
   here seems ignored, that file is why — put durable settings here.
4. Never edit `/etc/niri/config.kdl` directly; overrides belong in
   `~/.config/niri/config.kdl` below the includes, so distro updates
   keep flowing in.

### If something looks wrong

- **Black screen (VM):** enable 3D acceleration in the VM display settings.
- **Config error:** a panel/notification shows the file and line;
  the validate commands in Verification print the same diagnostics.
- **Colors not applying to an app:** run `noctalia msg templates-apply`,
  then restart the app (window decorations need an app restart too).
- **A setting has no effect:** check the GUI `settings.toml`
  precedence note above; move that file aside to test.

</details>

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
sudo dnf install -y luciole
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
