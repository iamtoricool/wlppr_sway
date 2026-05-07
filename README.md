# Sway Wallpaper Utility (wlppr)

A bash utility for managing and cycling through wallpapers in the sway window manager using mpvpaper.

## Description

This utility allows you to easily cycle through wallpapers stored in your `~/Pictures/Wallpapers` directory. It supports multiple image and video formats including animated wallpapers (GIF, video), and maintains the current wallpaper choice across sway configuration reloads.

## Features

- Cycle through wallpapers with next/prev commands
- Persistent wallpaper selection across sway reloads
- Support for animated wallpapers (GIF, video)
- Support for multiple image formats
- Simple keybinding integration
- Automatic wallpaper directory creation

## Prerequisites

- **sway window manager** (installed and running)
- **bash shell** (default on most Linux systems)
- **mpvpaper** - Video wallpaper player for wlroots compositors
- Image/video files in supported formats

### Installing mpvpaper

**Arch Linux (AUR):**
```bash
paru -S mpvpaper
```

**Building from source:**
```bash
git clone --single-branch https://github.com/GhostNaN/mpvpaper
cd mpvpaper
meson setup build --prefix=/usr/local
ninja -C build
sudo ninja -C build install
```

## Installation

### Step 1: Clone the Repository

Clone this repository to your sway configuration directory:

```bash
# Create the parent directory if it doesn't exist
mkdir -p ~/.config/sway/modules/utils

# Clone the repository
cd ~/.config/sway/modules/utils
git clone https://github.com/iamtoricool/wlppr_sway.git wlppr
```

### Step 2: Make the Script Executable

```bash
chmod +x ~/.config/sway/modules/utils/wlppr/wlppr_util.sh
```

### Step 3: Create Wallpapers Directory

Create the directory where your wallpapers will be stored:

```bash
mkdir -p ~/Pictures/Wallpapers
```

### Step 4: Integrate with Sway Configuration

Add the following line to your main sway config file (`~/.config/sway/config`):

```
include ~/.config/sway/modules/utils/wlppr/config
```

This will include the wallpaper utility configuration, start mpvpaper on launch, and register the keybindings.

## Configuration

### Keybindings

The utility provides keybindings in a special "wlppr" mode:

- **Activate wallpaper mode**: `$mod+Alt+w`
- **Next wallpaper**: `n`
- **Previous wallpaper**: `p`
- **Exit mode**: `Return` or `Escape`

### Adding Wallpapers

1. Place your wallpaper images or videos in `~/Pictures/Wallpapers/`
2. Supported image formats: `.jpg`, `.jpeg`, `.png`, `.jxl`, `.gif`, `.webp`, `.bmp`, `.pnm`, `.tiff`, `.avif`
3. Supported video formats: `.mp4`, `.webm`
4. The utility will automatically detect and sort them

### Customizing

You can modify keybindings in the `config` file or adjust wallpaper settings in `wlppr_util.sh`:

- **Fill mode**: Default is `fill` (`panscan=1.0`)
- **Background color**: Default is black (`#000000`)

## Usage

### Using Keybindings

1. Press `$mod+Alt+w` to enter wallpaper mode
2. Press `n` for next wallpaper or `p` for previous
3. Press `Return` or `Escape` to exit the mode

### Command Line Usage

You can also run the script directly:

```bash
# Go to next wallpaper
~/.config/sway/modules/utils/wlppr/wlppr_util.sh next

# Go to previous wallpaper
~/.config/sway/modules/utils/wlppr/wlppr_util.sh prev
```

## How It Works

- The utility scans `~/Pictures/Wallpapers/` for supported image and video files
- It maintains an index file (`wlppr.index`) to track the current wallpaper
- Uses `mpvpaper` instead of swaybg for better format support including animated wallpapers
- When you switch wallpapers, it kills the old mpvpaper instance and starts a new one
- The current wallpaper command is saved in `wlppr.conf` for persistence across sway reloads
- Sway automatically starts mpvpaper on launch by reading `wlppr.conf`

## Troubleshooting

### No wallpapers found
- Ensure you have image/video files in `~/Pictures/Wallpapers/`
- Check that files have the correct extensions
- Verify file permissions allow reading

### mpvpaper not installed
- Install mpvpaper from AUR or build from source
- Run `mpvpaper --help` to verify installation

### Keybindings not working
- Ensure the config file is properly included in your main sway config
- Reload sway configuration after making changes: `$mod+Shift+c`
- Check for syntax errors in your sway config

### Script not executable
- Run: `chmod +x ~/.config/sway/modules/utils/wlppr/wlppr_util.sh`

### Wallpaper not showing on startup
- Check sway logs: `swaybar` or journalctl for errors
- Verify the wallpaper path in `wlppr.conf` exists

## File Structure

```
~/.config/sway/modules/utils/wlppr/
├── wlppr_util.sh    # Main wallpaper utility script
├── wlppr.conf       # Current wallpaper (mpvpaper command) - generated at runtime
├── wlppr.index      # Current wallpaper index - generated at runtime
├── config           # Sway config snippet with keybindings
└── README.md        # This file

~/Pictures/Wallpapers/
└── your_wallpapers_here
```

## License

This utility is provided as-is for managing wallpapers in sway.