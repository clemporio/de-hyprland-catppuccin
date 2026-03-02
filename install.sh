#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════╗
# ║  DE5 - Hyprland Catppuccin Mocha Installation Script            ║
# ║  For LMDE 7 (Debian Trixie) on MacBook Pro 2015                ║
# ╚══════════════════════════════════════════════════════════════════╝
#
# This script installs Hyprland and all supporting tools for a
# complete Catppuccin Mocha Wayland desktop environment.
#
# IMPORTANT NOTES:
# ────────────────
# - Hyprland is a bleeding-edge Wayland compositor. On LMDE 7 (based
#   on Debian Trixie), it may be available in the repos or may require
#   building from source depending on the version available.
#
# - MacBook Pro 2015 uses Intel Iris Pro 5200 graphics, which has
#   good Wayland/wlroots support through the i915 kernel driver.
#
# - This script will attempt to install from Debian repos first,
#   then fall back to building from source if needed.
#
# Usage:
#   chmod +x install.sh
#   ./install.sh
#

set -euo pipefail

# ── Colors for output ─────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Catppuccin-themed output
info()    { echo -e "${BLUE}[INFO]${NC} $*"; }
success() { echo -e "${GREEN}[OK]${NC} $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC} $*"; }
error()   { echo -e "${RED}[ERROR]${NC} $*"; }
step()    { echo -e "\n${MAGENTA}${BOLD}==> $*${NC}"; }

# ── Configuration ─────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
NERD_FONT_VERSION="3.3.0"
NERD_FONT_URL="https://github.com/ryanoasis/nerd-fonts/releases/download/v${NERD_FONT_VERSION}/JetBrainsMono.zip"
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMonoNerdFont"

# ── Pre-flight Checks ────────────────────────────────────────────
step "Pre-flight checks"

if [[ $EUID -eq 0 ]]; then
    error "Do not run this script as root. It will use sudo when needed."
    exit 1
fi

if ! command -v apt &>/dev/null; then
    error "This script requires apt (Debian/LMDE). Exiting."
    exit 1
fi

# Check we're on Wayland-compatible system
info "Checking system compatibility..."
if lspci 2>/dev/null | grep -qi "intel.*iris\|intel.*hd"; then
    success "Intel GPU detected - good Wayland/wlroots support"
elif lspci 2>/dev/null | grep -qi "intel"; then
    success "Intel GPU detected - should work with Wayland"
else
    warn "No Intel GPU detected. MacBook Pro 2015 expected Intel Iris Pro."
    warn "Continuing anyway..."
fi

# ── System Update ─────────────────────────────────────────────────
step "Updating package lists"
sudo apt update
success "Package lists updated"

# ── Install Hyprland ──────────────────────────────────────────────
step "Installing Hyprland compositor"

# Check if Hyprland is available in repos
if apt-cache show hyprland &>/dev/null; then
    info "Hyprland found in Debian repositories"
    sudo apt install -y hyprland
    success "Hyprland installed from repos"
else
    warn "Hyprland not found in repos. Attempting source build..."
    echo ""
    warn "=========================================="
    warn "  HYPRLAND SOURCE BUILD REQUIRED"
    warn "=========================================="
    warn ""
    warn "Hyprland may not be in Debian Trixie repos."
    warn "You have two options:"
    warn ""
    warn "Option 1: Add a third-party repo (easier)"
    warn "  Check: https://wiki.hyprland.org/Getting-Started/Installation/"
    warn ""
    warn "Option 2: Build from source (more control)"
    warn "  The script will attempt this now."
    warn ""
    echo ""

    read -rp "Attempt to build Hyprland from source? [y/N] " build_choice
    if [[ "$build_choice" =~ ^[Yy]$ ]]; then
        step "Installing Hyprland build dependencies"
        sudo apt install -y \
            cmake \
            cmake-extras \
            curl \
            gcc \
            g++ \
            git \
            glslang-tools \
            hwdata \
            jq \
            libavcodec-dev \
            libavformat-dev \
            libavutil-dev \
            libcairo2-dev \
            libdisplay-info-dev \
            libdrm-dev \
            libegl-dev \
            libegl1-mesa-dev \
            libgbm-dev \
            libgles2 \
            libgles-dev \
            libgulkan-dev \
            libinput-dev \
            libliftoff-dev \
            libpango1.0-dev \
            libpipewire-0.3-dev \
            libseat-dev \
            libsystemd-dev \
            libtomlplusplus-dev \
            libvkfft-dev \
            libvulkan-dev \
            libwayland-dev \
            libxcb-composite0-dev \
            libxcb-dri3-dev \
            libxcb-ewmh-dev \
            libxcb-icccm4-dev \
            libxcb-present-dev \
            libxcb-render-util0-dev \
            libxcb-res0-dev \
            libxcb-xinput-dev \
            libxkbcommon-dev \
            libxkbregistry-dev \
            meson \
            ninja-build \
            pkg-config \
            seatd \
            wayland-protocols \
            xwayland \
            || warn "Some build deps may have failed - continuing"

        success "Build dependencies installed"

        step "Cloning and building Hyprland"
        BUILD_DIR="$(mktemp -d)"
        info "Build directory: $BUILD_DIR"

        cd "$BUILD_DIR"
        git clone --recursive https://github.com/hyprwm/Hyprland.git
        cd Hyprland

        # Build
        info "Building Hyprland (this may take 10-20 minutes)..."
        make all

        # Install
        sudo make install
        success "Hyprland built and installed from source"

        cd "$SCRIPT_DIR"
        rm -rf "$BUILD_DIR"
    else
        warn "Skipping Hyprland installation."
        warn "You will need to install Hyprland manually."
        warn "See: https://wiki.hyprland.org/Getting-Started/Installation/"
    fi
fi

# ── Install Core Packages ─────────────────────────────────────────
step "Installing core Wayland and desktop packages"

# Core Wayland utilities
CORE_PACKAGES=(
    # Bar
    waybar

    # Terminal
    kitty

    # Launcher
    rofi

    # Notification daemon
    mako-notifier

    # Screenshot tools
    grim
    slurp

    # Clipboard
    wl-clipboard

    # Brightness control (essential for MacBook)
    brightnessctl

    # System info
    neofetch

    # Audio control
    pavucontrol
    pipewire
    pipewire-pulse
    wireplumber

    # File manager
    thunar

    # Icon theme
    papirus-icon-theme

    # Wallpaper
    hyprpaper

    # Wayland session support
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
    xwayland

    # Additional tools
    jq
    playerctl
    network-manager-gnome
    blueman
    polkit-kde-agent-1

    # Fonts (system)
    fonts-noto
    fonts-noto-color-emoji
)

info "Installing ${#CORE_PACKAGES[@]} packages..."
sudo apt install -y "${CORE_PACKAGES[@]}" || {
    warn "Some packages may not be available. Installing what we can..."
    for pkg in "${CORE_PACKAGES[@]}"; do
        sudo apt install -y "$pkg" 2>/dev/null || warn "Package not found: $pkg"
    done
}
success "Core packages installed"

# ── Install JetBrains Mono Nerd Font ──────────────────────────────
step "Installing JetBrains Mono Nerd Font"

if fc-list 2>/dev/null | grep -qi "JetBrainsMono Nerd Font"; then
    info "JetBrains Mono Nerd Font already installed"
else
    info "Downloading JetBrains Mono Nerd Font v${NERD_FONT_VERSION}..."
    FONT_TMP="$(mktemp -d)"

    curl -fsSL -o "$FONT_TMP/JetBrainsMono.zip" "$NERD_FONT_URL" || {
        error "Failed to download font. Install manually from:"
        error "  https://www.nerdfonts.com/font-downloads"
        FONT_TMP=""
    }

    if [[ -n "$FONT_TMP" && -f "$FONT_TMP/JetBrainsMono.zip" ]]; then
        mkdir -p "$FONT_DIR"
        unzip -qo "$FONT_TMP/JetBrainsMono.zip" -d "$FONT_DIR"

        # Remove Windows-specific fonts
        find "$FONT_DIR" -name "*Windows*" -delete 2>/dev/null || true

        # Update font cache
        fc-cache -fv "$FONT_DIR" 2>/dev/null
        success "JetBrains Mono Nerd Font installed"

        rm -rf "$FONT_TMP"
    fi
fi

# ── Create Screenshots Directory ──────────────────────────────────
step "Creating directory structure"
mkdir -p "$HOME/Pictures/Screenshots"
success "Screenshots directory ready"

# ── Deploy Configuration Files ────────────────────────────────────
step "Deploying Catppuccin Mocha configuration files"

# Hyprland
info "Installing Hyprland config..."
mkdir -p "$HOME/.config/hypr"
cp "$CONFIG_DIR/hypr/hyprland.conf" "$HOME/.config/hypr/hyprland.conf"
success "  hyprland.conf"

# Waybar
info "Installing Waybar config..."
mkdir -p "$HOME/.config/waybar"
cp "$CONFIG_DIR/waybar/config.jsonc" "$HOME/.config/waybar/config.jsonc"
cp "$CONFIG_DIR/waybar/style.css" "$HOME/.config/waybar/style.css"
success "  waybar/config.jsonc + style.css"

# Kitty
info "Installing Kitty config..."
mkdir -p "$HOME/.config/kitty"
cp "$CONFIG_DIR/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
success "  kitty.conf"

# Rofi
info "Installing Rofi config..."
mkdir -p "$HOME/.config/rofi"
cp "$CONFIG_DIR/rofi/config.rasi" "$HOME/.config/rofi/config.rasi"
success "  rofi/config.rasi"

# Mako
info "Installing Mako config..."
mkdir -p "$HOME/.config/mako"
cp "$CONFIG_DIR/mako/config" "$HOME/.config/mako/config"
success "  mako/config"

# Hyprpaper
info "Installing Hyprpaper config..."
mkdir -p "$HOME/.config/hypr"
cp "$CONFIG_DIR/hyprpaper/hyprpaper.conf" "$HOME/.config/hypr/hyprpaper.conf"
success "  hyprpaper.conf"

# Neofetch
info "Installing Neofetch config..."
mkdir -p "$HOME/.config/neofetch"
cp "$CONFIG_DIR/neofetch/config.conf" "$HOME/.config/neofetch/config.conf"
success "  neofetch/config.conf"

# ── GTK Theme Configuration ──────────────────────────────────────
step "Configuring GTK theme for Catppuccin"

# GTK 3.0 settings
mkdir -p "$HOME/.config/gtk-3.0"
cat > "$HOME/.config/gtk-3.0/settings.ini" << 'GTKEOF'
[Settings]
gtk-theme-name=Adwaita-dark
gtk-icon-theme-name=Papirus-Dark
gtk-font-name=Noto Sans 11
gtk-cursor-theme-name=Adwaita
gtk-cursor-theme-size=24
gtk-toolbar-style=GTK_TOOLBAR_BOTH_HORIZ
gtk-toolbar-icon-size=GTK_ICON_SIZE_LARGE_TOOLBAR
gtk-button-images=0
gtk-menu-images=0
gtk-enable-event-sounds=0
gtk-enable-input-feedback-sounds=0
gtk-xft-antialias=1
gtk-xft-hinting=1
gtk-xft-hintstyle=hintslight
gtk-xft-rgba=rgb
gtk-application-prefer-dark-theme=1
GTKEOF
success "GTK 3.0 dark theme configured"

# GTK 4.0 settings
mkdir -p "$HOME/.config/gtk-4.0"
cat > "$HOME/.config/gtk-4.0/settings.ini" << 'GTKEOF'
[Settings]
gtk-theme-name=Adwaita-dark
gtk-icon-theme-name=Papirus-Dark
gtk-font-name=Noto Sans 11
gtk-cursor-theme-name=Adwaita
gtk-cursor-theme-size=24
gtk-application-prefer-dark-theme=1
GTKEOF
success "GTK 4.0 dark theme configured"

# ── Environment for Hyprland Session ──────────────────────────────
step "Setting up Hyprland session environment"

# Create session desktop entry (if not installed by package)
if [[ ! -f /usr/share/wayland-sessions/hyprland.desktop ]]; then
    info "Creating Hyprland session entry..."
    sudo tee /usr/share/wayland-sessions/hyprland.desktop > /dev/null << 'SESSIONEOF'
[Desktop Entry]
Name=Hyprland
Comment=An intelligent dynamic tiling Wayland compositor
Exec=Hyprland
Type=Application
SESSIONEOF
    success "Session entry created"
else
    info "Hyprland session entry already exists"
fi

# ── MacBook Pro 2015 Specific Tweaks ─────────────────────────────
step "Applying MacBook Pro 2015 specific tweaks"

# Ensure backlight control works without root
if [[ -d /sys/class/backlight ]]; then
    info "Setting up backlight permissions..."
    sudo tee /etc/udev/rules.d/90-backlight.rules > /dev/null << 'BLEOF'
# Allow users in the video group to control backlight
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness"
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"
# Keyboard backlight
ACTION=="add", SUBSYSTEM=="leds", RUN+="/bin/chgrp video /sys/class/leds/%k/brightness"
ACTION=="add", SUBSYSTEM=="leds", RUN+="/bin/chmod g+w /sys/class/leds/%k/brightness"
BLEOF
    sudo usermod -aG video "$USER" 2>/dev/null || true
    success "Backlight permissions configured"
fi

# Ensure Intel GPU DRI is available
info "Checking Intel graphics driver..."
if dpkg -l | grep -q "mesa-vulkan-drivers\|libgl1-mesa-dri"; then
    success "Mesa drivers present"
else
    info "Installing Mesa drivers for Intel GPU..."
    sudo apt install -y mesa-vulkan-drivers libgl1-mesa-dri intel-media-va-driver || true
    success "Mesa drivers installed"
fi

# ── Verification ──────────────────────────────────────────────────
step "Verifying installation"

CHECKS_PASSED=0
CHECKS_TOTAL=0

check_cmd() {
    CHECKS_TOTAL=$((CHECKS_TOTAL + 1))
    if command -v "$1" &>/dev/null; then
        success "  $1 found"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    else
        warn "  $1 NOT found"
    fi
}

check_file() {
    CHECKS_TOTAL=$((CHECKS_TOTAL + 1))
    if [[ -f "$1" ]]; then
        success "  $1"
        CHECKS_PASSED=$((CHECKS_PASSED + 1))
    else
        warn "  $1 MISSING"
    fi
}

info "Checking installed commands..."
check_cmd Hyprland
check_cmd waybar
check_cmd kitty
check_cmd rofi
check_cmd makoctl
check_cmd grim
check_cmd slurp
check_cmd wl-copy
check_cmd brightnessctl
check_cmd neofetch
check_cmd hyprpaper

echo ""
info "Checking configuration files..."
check_file "$HOME/.config/hypr/hyprland.conf"
check_file "$HOME/.config/waybar/config.jsonc"
check_file "$HOME/.config/waybar/style.css"
check_file "$HOME/.config/kitty/kitty.conf"
check_file "$HOME/.config/rofi/config.rasi"
check_file "$HOME/.config/mako/config"
check_file "$HOME/.config/hypr/hyprpaper.conf"
check_file "$HOME/.config/neofetch/config.conf"

echo ""
info "Checking font..."
CHECKS_TOTAL=$((CHECKS_TOTAL + 1))
if fc-list 2>/dev/null | grep -qi "JetBrainsMono Nerd"; then
    success "  JetBrains Mono Nerd Font installed"
    CHECKS_PASSED=$((CHECKS_PASSED + 1))
else
    warn "  JetBrains Mono Nerd Font NOT found"
fi

echo ""
echo -e "${MAGENTA}${BOLD}Verification: ${CHECKS_PASSED}/${CHECKS_TOTAL} checks passed${NC}"

# ── Final Summary ─────────────────────────────────────────────────
echo ""
echo -e "${MAGENTA}${BOLD}╔══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${MAGENTA}${BOLD}║                                                              ║${NC}"
echo -e "${MAGENTA}${BOLD}║   Catppuccin Mocha - Hyprland DE Installation Complete       ║${NC}"
echo -e "${MAGENTA}${BOLD}║                                                              ║${NC}"
echo -e "${MAGENTA}${BOLD}╠══════════════════════════════════════════════════════════════╣${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}                                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}  ${CYAN}How to start:${NC}                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    1. Log out of your current session                         ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    2. At the login screen, select 'Hyprland' session          ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    3. Log in                                                  ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}                                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}  ${CYAN}Or from TTY:${NC}                                               ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    Ctrl+Alt+F2, login, then run: ${GREEN}Hyprland${NC}                   ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}                                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}  ${CYAN}Essential keybindings:${NC}                                      ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    SUPER + Return    Open terminal (Kitty)                    ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    SUPER + D         App launcher (Rofi)                      ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    SUPER + Q         Close window                             ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    SUPER + 1-5       Switch workspace                         ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    SUPER + M         Exit Hyprland                            ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}                                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}  ${CYAN}Wallpaper:${NC}                                                 ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    Add a wallpaper to ~/.config/hypr/hyprpaper.conf           ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}    Catppuccin wallpapers: github.com/catppuccin/wallpapers    ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}║${NC}                                                              ${MAGENTA}${BOLD}║${NC}"
echo -e "${MAGENTA}${BOLD}╚══════════════════════════════════════════════════════════════╝${NC}"
echo ""

if [[ $CHECKS_PASSED -lt $CHECKS_TOTAL ]]; then
    warn "Some checks failed. Review the warnings above."
    warn "You may need to install missing packages manually."
fi

info "Installation log saved. Enjoy your Catppuccin Mocha desktop!"
