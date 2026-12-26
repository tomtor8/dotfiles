# Losslesscut Appimage

- try to run the application from terminal
- in case of Vulcan related errors try install these packages

sudo pacman -S libva-utils (diagnostic tool for intel related stuff)

sudo pacman -S intel-media-driver

sudo pacman -S vulkan-intel

# Obsidian

- this requires installing `fuse2` via pacman
- also change the appimage file name to Obsidian.AppImage after downloading, the original name has a version number that would interfere with new versions

To make `obsidian://` links open it:

```fish
xdg-mime default obsidian.desktop x-scheme-handler/obsidian
```

# After creating desktop files

- run `update-desktop-database ~/.local/share/applications`
