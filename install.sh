#!/bin/bash

# Install script for Hyprland, Hyprpanel, and SwayNC setup on Arch Linux

set -e

echo "Starting installation..."

# Check for yay (AUR helper)
if ! command -v yay &> /dev/null; then
    echo "Error: 'yay' is not installed. Please install yay to proceed with AUR packages."
    exit 1
fi

# Install official packages
echo "Installing official packages..."
sudo pacman -S --noconfirm --needed hyprland swaync python-pywal

# Install AUR packages
echo "Installing AUR packages..."
# Assuming hyprpanel is available in AUR as hyprpanel-git or similar. 
# If not, one might need to install from source. 
# Based on your setup, I'll try to install hyprpanel-git.
yay -S --noconfirm --needed hyprpanel-git ttf-font-awesome

# Backup existing configurations
echo "Backing up existing configurations..."
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$HOME/.config/dotfiles_backup_$TIMESTAMP"
mkdir -p "$BACKUP_DIR"

for config in hypr hyprpanel swaync; do
    if [ -d "$HOME/.config/$config" ]; then
        echo "Backing up $config to $BACKUP_DIR"
        mv "$HOME/.config/$config" "$BACKUP_DIR/"
    fi
done

# Copy new configurations
echo "Applying new configurations..."
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.config/hypr"
mkdir -p "$HOME/.config/hyprpanel"
mkdir -p "$HOME/.config/swaync"

cp -r "$SCRIPT_DIR/hypr/"* "$HOME/.config/hypr/"
cp -r "$SCRIPT_DIR/hyprpanel/"* "$HOME/.config/hyprpanel/"
cp -r "$SCRIPT_DIR/swaync/"* "$HOME/.config/swaync/"

echo "Installation complete!"
echo "Please restart Hyprland or reload the configs to see changes."
echo "Backup of old configs is located at: $BACKUP_DIR"
