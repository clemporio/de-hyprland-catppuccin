# Catppuccin Mocha - Hyprland Desktop Environment

**DE5 - The Bonus Desktop: A Modern Wayland Tiling Compositor**

This is the 5th and bonus desktop environment for LMDE 7 on MacBook Pro 2015.
Hyprland is the newest, most modern option in this collection -- a dynamic tiling
Wayland compositor with smooth animations, blur effects, and rounded corners,
themed entirely in the hugely popular **Catppuccin Mocha** color scheme.

---

## Overview

| Property       | Value                                    |
|----------------|------------------------------------------|
| Compositor     | Hyprland (Wayland)                       |
| Color Scheme   | Catppuccin Mocha (darkest variant)       |
| Status Bar     | Waybar                                   |
| Terminal       | Kitty                                    |
| App Launcher   | Rofi (Wayland fork)                      |
| Notifications  | Mako                                     |
| Wallpaper      | Hyprpaper                                |
| Font           | JetBrains Mono Nerd Font                 |
| Icons          | Papirus-Dark                             |
| Layout         | Dwindle (auto-tiling)                    |
| Target         | LMDE 7 / Debian Trixie, MacBook Pro 2015|

---

## Catppuccin Mocha Color Palette

Catppuccin is a community-driven pastel theme with warm, cozy colors.
Mocha is the darkest of the four flavors (Latte, Frappe, Macchiato, Mocha).

### Accent Colors

| Name      | Hex       | Preview | Usage                    |
|-----------|-----------|---------|--------------------------|
| Rosewater | `#f5e0dc` |         | Cursor, selection        |
| Flamingo  | `#f2cdcd` |         | Special highlights       |
| Pink      | `#f5c2e7` |         | Magenta terminal color   |
| Mauve     | `#cba6f7` |         | Primary accent, borders  |
| Red       | `#f38ba8` |         | Errors, critical, urgent |
| Maroon    | `#eba0ac` |         | Warnings                 |
| Peach     | `#fab387` |         | Memory indicator         |
| Yellow    | `#f9e2af` |         | Warnings, highlights     |
| Green     | `#a6e3a1` |         | Success, battery         |
| Teal      | `#94e2d5` |         | Cyan terminal color      |
| Sky       | `#89dceb` |         | CPU indicator            |
| Sapphire  | `#74c7ec` |         | Links, info              |
| Blue      | `#89b4fa` |         | Border gradient end      |
| Lavender  | `#b4befe` |         | Clock, secondary accent  |

### Base Colors

| Name     | Hex       | Usage                          |
|----------|-----------|--------------------------------|
| Text     | `#cdd6f4` | Primary text                   |
| Subtext1 | `#bac2de` | Secondary text                 |
| Subtext0 | `#a6adc8` | Tertiary text                  |
| Overlay2 | `#9399b2` | Overlay elements               |
| Overlay1 | `#7f849c` | Inactive text                  |
| Overlay0 | `#6c7086` | Placeholder text               |
| Surface2 | `#585b70` | Inactive borders               |
| Surface1 | `#45475a` | Hover backgrounds              |
| Surface0 | `#313244` | Module backgrounds, cards      |
| Base     | `#1e1e2e` | Primary background             |
| Mantle   | `#181825` | Deeper background              |
| Crust    | `#11111b` | Deepest background, text on accent |

---

## File Structure

```
DE5-hyprland-catppuccin/
├── config/
│   ├── hypr/
│   │   └── hyprland.conf        # Main Hyprland compositor config
│   ├── waybar/
│   │   ├── config.jsonc          # Waybar modules and layout
│   │   └── style.css             # Waybar Catppuccin Mocha styling
│   ├── kitty/
│   │   └── kitty.conf            # Terminal with full Mocha palette
│   ├── rofi/
│   │   └── config.rasi           # Application launcher theme
│   ├── mako/
│   │   └── config                # Notification daemon config
│   ├── hyprpaper/
│   │   └── hyprpaper.conf        # Wallpaper daemon config
│   └── neofetch/
│       └── config.conf           # System info display
├── install.sh                    # Automated installation script
└── README.md                     # This file
```

---

## Packages

### Required

| Package                        | Purpose                         |
|--------------------------------|---------------------------------|
| `hyprland`                     | Wayland compositor              |
| `waybar`                       | Status bar                      |
| `kitty`                        | GPU-accelerated terminal        |
| `rofi`                         | Application launcher            |
| `mako-notifier`                | Notification daemon             |
| `hyprpaper`                    | Wallpaper daemon                |
| `grim`                         | Screenshot (full screen)        |
| `slurp`                        | Screenshot region selector      |
| `wl-clipboard`                 | Wayland clipboard               |
| `brightnessctl`                | Screen/keyboard brightness      |
| `pipewire` + `wireplumber`     | Audio server                    |
| `pavucontrol`                  | Audio GUI                       |
| `xdg-desktop-portal-hyprland`  | Desktop integration             |
| `xdg-desktop-portal-gtk`       | File dialogs                    |
| `xwayland`                     | X11 app compatibility           |

### Recommended

| Package                | Purpose                            |
|------------------------|------------------------------------|
| `thunar`               | File manager                       |
| `papirus-icon-theme`   | Icon theme                         |
| `playerctl`            | Media key support                  |
| `network-manager-gnome`| Network management tray            |
| `blueman`              | Bluetooth management               |
| `neofetch`             | System information                 |
| `jq`                   | JSON processing (for screenshots)  |

---

## Keybindings

### Essential

| Binding              | Action                    |
|----------------------|---------------------------|
| `SUPER + Return`     | Open Kitty terminal       |
| `SUPER + D`          | Open Rofi launcher        |
| `SUPER + Q`          | Close active window       |
| `SUPER + M`          | Exit Hyprland             |

### Window Management

| Binding                    | Action                    |
|----------------------------|---------------------------|
| `SUPER + V`                | Toggle floating           |
| `SUPER + F`                | Fullscreen                |
| `SUPER + P`                | Pseudo-tile (dwindle)     |
| `SUPER + J`                | Toggle split direction    |
| `SUPER + Arrow Keys`       | Move focus                |
| `SUPER + SHIFT + Arrows`   | Move window               |
| `SUPER + CTRL + Arrows`    | Resize window             |
| `SUPER + Left Click Drag`  | Move window (mouse)       |
| `SUPER + Right Click Drag` | Resize window (mouse)     |

### Workspaces

| Binding              | Action                         |
|----------------------|--------------------------------|
| `SUPER + 1-5`        | Switch to workspace 1-5       |
| `SUPER + SHIFT + 1-5`| Move window to workspace 1-5  |
| `SUPER + Scroll`     | Cycle through workspaces      |
| 3-finger swipe       | Swipe between workspaces      |

### Media and Hardware

| Binding                    | Action                    |
|----------------------------|---------------------------|
| `Volume Up/Down/Mute`     | Audio control (PipeWire)  |
| `Brightness Up/Down`      | Screen brightness         |
| `Kbd Brightness Up/Down`  | Keyboard backlight        |
| `Media Play/Prev/Next`    | Media playback            |

### Screenshots

| Binding               | Action                         |
|-----------------------|--------------------------------|
| `Print Screen`        | Capture full screen            |
| `SUPER + SHIFT + S`   | Capture selected region        |
| `SUPER + Print`       | Capture active window          |

Screenshots are saved to `~/Pictures/Screenshots/`.

---

## Visual Features

### Animations

- **Window open/close**: Smooth slide with overshoot bezier curve
- **Fade transitions**: Deceleration curve for natural feel
- **Workspace switching**: Vertical slide animation
- **Border gradient**: Animated color angle rotation (Mauve to Blue)
- **All animations**: Custom bezier curves for buttery movement

### Blur and Transparency

- **Terminal (Kitty)**: 92% opacity with background blur
- **Waybar**: 85% opacity with backdrop blur
- **Inactive windows**: 92% opacity for depth perception
- **Blur**: 7px radius, 3 passes for smooth frosted glass effect

### Rounded Corners

- **Windows**: 10px border radius
- **Waybar modules**: 20px pill-shaped backgrounds
- **Notifications (Mako)**: 10px matching radius
- **Rofi launcher**: 12px window radius, 8px element radius

### Active Border Gradient

The active window border uses an animated gradient:
- Start: Mauve (`#cba6f7`)
- End: Blue (`#89b4fa`)
- Angle: 45 degrees, continuously rotating

---

## Installation

### Quick Install

```bash
cd DE5-hyprland-catppuccin
chmod +x install.sh
./install.sh
```

### Manual Install

1. Install Hyprland (see note below about Debian availability)
2. Install packages: `sudo apt install waybar kitty rofi mako-notifier grim slurp wl-clipboard brightnessctl hyprpaper`
3. Install JetBrains Mono Nerd Font from https://www.nerdfonts.com/
4. Copy configs:
   ```bash
   cp -r config/hypr/* ~/.config/hypr/
   cp -r config/waybar/* ~/.config/waybar/
   cp -r config/kitty/* ~/.config/kitty/
   cp -r config/rofi/* ~/.config/rofi/
   cp -r config/mako/* ~/.config/mako/
   cp -r config/neofetch/* ~/.config/neofetch/
   ```
5. Log out and select "Hyprland" at the login screen

### Starting Hyprland

- **From display manager**: Select "Hyprland" session at the login screen
- **From TTY**: Press `Ctrl+Alt+F2`, log in, and run `Hyprland`

---

## Hyprland on LMDE 7 / Debian Trixie

Hyprland is a fast-moving project. On LMDE 7 (based on Debian Trixie):

- **Check repos first**: `apt-cache show hyprland` -- Trixie may have it packaged
- **If not in repos**: Build from source using the install script's guided process
- **Dependencies**: Hyprland requires wlroots (bundled in recent versions), plus
  various Wayland, EGL, and Vulkan development libraries
- **Build time**: Expect 10-20 minutes for a full source build on the MacBook Pro 2015

### Build from Source (Manual)

```bash
# Install build deps (see install.sh for full list)
sudo apt install cmake meson ninja-build gcc g++ \
    libwayland-dev libdrm-dev libinput-dev libxkbcommon-dev \
    libgbm-dev libegl-dev libvulkan-dev wayland-protocols

# Clone and build
git clone --recursive https://github.com/hyprwm/Hyprland.git
cd Hyprland
make all
sudo make install
```

---

## MacBook Pro 2015 Compatibility

### Graphics

The MacBook Pro 2015 uses Intel Iris Pro 5200 (Broadwell GT3e) graphics.
This GPU has **excellent** Wayland and wlroots support through the `i915`
kernel driver and Mesa. Hyprland's OpenGL renderer works well with Intel GPUs.

### Display

- Internal display: 2560x1600 Retina (15") or 2560x1600 (13")
- Hyprland auto-detects the display. Scaling is set to 1x by default.
- For HiDPI scaling, modify the monitor line in hyprland.conf:
  ```
  monitor = eDP-1, 2560x1600@60, 0x0, 1.5
  ```

### Touchpad

- The Force Touch trackpad works through libinput
- Natural scroll and tap-to-click are enabled
- Three-finger workspace swipe gestures are configured
- `clickfinger_behavior` is enabled for proper multi-finger clicks

### Keyboard

- The Apple keyboard layout works with standard `us` layout
- Function keys (F1-F12) work as media/brightness keys by default
- The `fn` key behavior depends on kernel driver (hid_apple)
- Keyboard backlight control is bound to the keyboard brightness keys

### Brightness

- Screen brightness requires `brightnessctl` and video group membership
- The install script sets up udev rules for non-root brightness control
- If brightness keys don't work, try: `sudo usermod -aG video $USER` and re-login

### Known Considerations

- **No NVIDIA**: The 2015 MacBook has Intel-only graphics, so no NVIDIA
  compatibility issues to worry about
- **Webcam**: The FaceTime HD camera (Broadcom) may need the `facetimehd`
  driver for full functionality
- **Wi-Fi**: Broadcom BCM43xx may need `broadcom-sta-dkms` or `b43-firmware`
- **Audio**: Intel HDA audio works well with PipeWire

---

## Customization

### Changing Wallpaper

1. Download a wallpaper (Catppuccin themed wallpapers recommended:
   https://github.com/catppuccin/wallpapers)
2. Edit `~/.config/hypr/hyprpaper.conf`:
   ```
   preload = ~/Pictures/wallpaper.png
   wallpaper = , ~/Pictures/wallpaper.png
   ```
3. Restart hyprpaper: `killall hyprpaper && hyprpaper &`

### Changing Accent Color

The Mauve (`#cba6f7`) accent is used as the primary color throughout.
To change it, search and replace in these files:
- `hyprland.conf` - border colors
- `waybar/style.css` - active workspace, accents
- `rofi/config.rasi` - selection highlight
- `mako/config` - notification border
- `kitty.conf` - tab bar, active border

### Adding More Workspaces

Edit `hyprland.conf` and add bindings for workspaces 6-10:
```
bind = $mainMod, 6, workspace, 6
bind = $mainMod SHIFT, 6, movetoworkspace, 6
```

---

## Credits

- **Catppuccin** - https://github.com/catppuccin/catppuccin
  - Soothing pastel theme created by the Catppuccin community
  - Licensed under MIT
- **Hyprland** - https://hyprland.org/
  - Created by Vaxry and contributors
  - A dynamic tiling Wayland compositor
- **Waybar** - https://github.com/Alexays/Waybar
- **Kitty** - https://sw.kovidgoyal.net/kitty/
- **Rofi** - https://github.com/lbonn/rofi (Wayland fork)
- **Mako** - https://github.com/emersion/mako
- **JetBrains Mono** - https://www.jetbrains.com/lp/mono/
- **Nerd Fonts** - https://www.nerdfonts.com/
- **Papirus Icons** - https://github.com/PapirusDevelopmentTeam/papirus-icon-theme

---

## Troubleshooting

### Hyprland won't start

- Check logs: `cat /tmp/hypr/$(ls -t /tmp/hypr/ | head -1)/hyprland.log`
- Ensure your GPU driver is loaded: `lsmod | grep i915`
- Try starting from TTY: `Ctrl+Alt+F2`, login, `Hyprland`

### No bar / Waybar missing

- Check if waybar is running: `pgrep waybar`
- Start manually: `waybar &`
- Check config syntax: `waybar -l debug`

### Blur not working

- Blur requires OpenGL compositing support
- Verify with: `glxinfo | grep "OpenGL renderer"`
- Intel Iris Pro should show hardware rendering

### Screen tearing

- Hyprland on Wayland should be tear-free by default
- If issues occur, try adding to hyprland.conf:
  ```
  env = WLR_DRM_NO_ATOMIC, 1
  ```

### Touchpad not working

- Check libinput: `libinput list-devices`
- The touchpad should appear as "Apple SPI Touchpad"
- Ensure `xf86-input-libinput` or equivalent is installed
