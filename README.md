# My Hyprland Dotfiles

This repository contains my configuration for Hyprland, Hyprpanel, and SwayNC.

## Components
- **Window Manager**: Hyprland
- **Bar/Panel**: Hyprpanel
- **Notifications**: SwayNC

## Installation (Arch Linux)

1. Clone this repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/dotfiles.git
   cd dotfiles
   ```

2. Run the installation script:
   ```bash
   ./install.sh
   ```

   This script will:
   - Install necessary packages using `pacman` and `yay`.
   - Backup your existing configurations to `~/.config/dotfiles_backup_<timestamp>`.
   - Copy the new configurations to `~/.config/`.

## Manual Installation

Copy the folders to your config directory:

```bash
cp -r hypr ~/.config/
cp -r hyprpanel ~/.config/
cp -r swaync ~/.config/
```
