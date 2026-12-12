# Dotfiles — Graphite / Hyprland (Lua + UWSM)

Personal Linux desktop configuration focused on **Hyprland** (modular Lua config launched under **UWSM**), dark/graphite visual consistency, low-latency **PipeWire** audio, and terminal-centric tooling.

## Stack & Highlights

- **Compositor & Session:** Hyprland configured via `hyprland.lua` and `modules/*.lua`, launched through **UWSM** (`.config/uwsm/env`), with `hyprlock`, `hyprpaper`, and `xdg-desktop-portal` (`hyprland;gtk` + `hypr-kdeconnect` for RemoteDesktop).
- **UI & Bars:** **Waybar**, **SwayNC** notification center & control panel, **wlogout** (Shutdown / Reboot / Logout), **wofi** (primary app launcher & `cliphist` menu), and **rofi** configs.
- **Theming (Qt / GTK / Cursors):** `Graphite-rimlessDark` in **Kvantum**, `qt5ct` & `qt6ct` (`kvantum-dark`, `Inter`, `CaskaydiaMono Nerd Font Mono`, `WhiteSur-dark` icons), `WinSur Dark Cursors`, plus custom Plasma/KDE color scheme (`NesskScheme.colors`) and desktop theme (`nessk`).
- **Audio & Media:** **PipeWire** & `pipewire-pulse` drop-ins (`48000 Hz`, tuned quantum/latency, `block-source-volume` rules for browsers/Discord/Vesktop/OBS), `swayosd`, and **OBS Studio** profile configured with `obs_nvenc_h264_tex`.
- **Shell & CLI:** **Zsh** (`.zshenv`, `.zprofile`, `.zshrc`) with **zinit**, **Powerlevel10k**, **fzf** / `fzf-tab`, **fastfetch**, **kitty**, **tmux**, **yazi**, and **micro** (`github-dark`).
- **Gaming:** `.config/environment.d/gaming.conf` (`__GL_SHADER_DISK_CACHE_SIZE`) and `.config/gamemode.ini`.

## Repository Structure

- `.config/hypr/` — `hyprland.lua`, `hyprlock.conf`, `hyprpaper.conf`, and `modules/` (`autostart.lua`, `binds.lua`, `decorations.lua`, `env.lua`, `input.lua`, `layout.lua`, `misc.lua`, `monitors.lua`, `windowrules.lua`)
- `.config/uwsm/env` — Session, NVIDIA/VA-API, toolkit, and cursor environment variables
- `.config/waybar/`, `.config/swaync/`, `.config/wlogout/`, `.config/wofi/`, `.config/rofi/` — Bar, notifications, power menu, and launchers
- `.config/Kvantum/`, `.config/qt5ct/`, `.config/qt6ct/`, `.local/share/` — Qt, Kvantum, cursor, and KDE/Plasma color/theme files
- `.config/pipewire/` — `pipewire.conf.d`, `pipewire-pulse.conf.d`, `client.conf.d`, and `jack.conf.d` overrides
- `.config/kitty/`, `.config/tmux/`, `.config/yazi/`, `.config/micro/`, `.config/fastfetch/` — Terminal and CLI configs
- `.config/obs-studio/`, `.config/gamemode.ini`, `.config/environment.d/gaming.conf` — Recording and gaming configs
- `.zshenv`, `.zprofile`, `.zshrc` — Shell environment, plugins, aliases (`update`, `ssh-pala`), and helpers (`tm`, `y`, `adbscr`)

## Dependencies

### Core & Wayland Desktop

- `hyprland` (with Lua config support as used by `hyprland.lua`)
- `uwsm`
- `waybar`
- `swaync`
- `wlogout`
- `wofi` (`rofi` and `rofimoji` if using rofi/emoji binds)
- `hyprlock`, `hyprpaper`
- `xdg-desktop-portal-hyprland`, `xdg-desktop-portal-gtk` (and `hypr-kdeconnect` / portal impl matching `portals.conf`)
- `wl-clipboard`, `cliphist`, `grim`, `slurp`, `hyprpicker`, `libnotify` (`notify-send`)

### Audio, OSD & System Utilities

- `pipewire`, `pipewire-pulse`, `wireplumber` (plus `pipewire-jack` if using JACK configs)
- `swayosd`
- `pavucontrol`, `pipewire` (`pactl` / `wpctl`), `bluetui`, `nm-connection-editor`, `networkmanager`, `util-linux` (`rfkill`)
- `thunar`, `exo`, `peazip` (optional, matched in `windowrules.lua`)

### Theming & Fonts

- `kvantum` (with `Graphite` / `Graphite-rimlessDark` theme assets)
- `qt5ct`, `qt6ct`
- `WhiteSur-dark` icon theme & `WinSur Dark Cursors` (or adjust `qt5ct.conf` / `qt6ct.conf` / `uwsm/env`)
- Fonts: `JetBrainsMono Nerd Font`, `CaskaydiaMono Nerd Font` (`CaskaydiaMono Nerd Font Mono`), `Inter`

### Shell, Terminal & Gaming

- `zsh`, `fzf`, `fastfetch`, `kitty`, `tmux`, `yazi`, `micro`
- Optional shell helpers: `nmap`, `android-tools` (`adb`, for `adbscr`), `nvm`
- `obs-studio` (with NVIDIA NVENC support), `gamemode`

## Keybinds (`hypr/modules/binds.lua`)

| Shortcut                                                | Action                                                            |
|:------------------------------------------------------- |:----------------------------------------------------------------- |
| `SUPER + C`                                             | Close active window                                               |
| `CTRL + ALT + T`                                        | Launch `kitty` (`uwsm app -- kitty`)                              |
| `SUPER + E`                                             | Launch `thunar`                                                   |
| `SUPER + R`                                             | Open `wofi` app launcher                                          |
| `SUPER + V`                                             | Clipboard history via `cliphist` + `wofi`                         |
| `SUPER + SHIFT + S`                                     | Region screenshot (`slurp` + `grim` -> file & clipboard)          |
| `SUPER + L`                                             | Lock screen with `hyprlock`                                       |
| `CTRL + SHIFT + P`                                      | Color picker (`hyprpicker -a`)                                    |
| `ALT + PERIOD`                                          | Emoji picker (`rofimoji`)                                         |
| `SUPER + F` / `SUPER + P` / `SUPER + J` / `SUPER + F11` | Toggle float, pseudo, layout split, maximize                      |
| `SUPER + Left/Right/Up/Down`                            | Focus window in direction                                         |
| `SUPER + [0-9]` / `SUPER + SHIFT + [0-9]`               | Switch workspace / move window to workspace                       |
| `SUPER + S` / `SUPER + ALT + S`                         | Toggle `special:magic` workspace / move window to it              |
| `XF86Audio*` / `XF86MonBrightness*`                     | Volume, mic mute, media keys, and brightness via `swayosd-client` |

## Installation & Notes

1. Back up existing files in `~/.config`, `~/.local/share`, and `~` (`.zshrc`, `.zprofile`, `.zshenv`), then symlink or copy the repository into `$HOME` (for example with `stow`).
2. Review machine-specific paths and hardware settings before applying:
   - Monitor outputs, resolutions, refresh rates, and positions in `.config/hypr/modules/monitors.lua` (`DP-1`, `DVI-D-1`) and cursor move coordinates in `.config/hypr/modules/autostart.lua`.
   - Hardcoded `/home/sononessunk/...` paths in `hyprpaper.conf`, `autostart.lua` (`~/Scripts/virtual_audio.sh` and Firefox profile path), `qt5ct.conf`, `qt6ct.conf`, and `obs-studio` `basic.ini`.
   - NVIDIA environment variables in `.config/uwsm/env` and `.config/hypr/modules/env.lua` (adjust or comment out if running non-NVIDIA hardware).
   - Backlight device in `.config/swaync/config.json` (`intel_backlight`) if using a desktop without laptop backlight control.

---

> **Note:** This `README.md` was generated with the assistance of AI based on the repository's configuration files and may contain minor inaccuracies or outdated details. Please verify paths, package names, and hardware-specific settings against the actual config files.
