# Dotfiles

## Hostname suffixes

- use hostname for machine specific settings
- don't forget to modify the suffixes of files to match your hostname(s)

## btop

- **don't link the config file itself**, just copy it to the btop config directory
- default themes are located at `/usr/share/btop/themes/` directory
- if you want to use custom themes, symlink the themes directory to `~/.config/btop/themes`
- in the btop.conf set the color_theme like this:

```conf
color_theme = "rose-pine"
```

## foot

- ready-made themes are located at `/usr/share/foot/themes/` directory

- include your theme in the `foot.ini` like this:

```ini
# from a custom theme
include=~/.local/share/dotfiles/themes/theme_name.ini
# directly from premade themes
include=/usr/share/foot/onedark
```

## GTK applications

### gtk3 and gtk4 css files

- if not already created, create `~/.config/gtk-3.0` and `~/.config/gtk-4.0` directories

> [!WARNING]
> Don't use the same gtk.css files in both directories. See below.

- GTK3 theming does not support `:root{}` and CSS variables so the `gtk.css` files in the gtk-3.0 directory shouldn't contain these lines
- link the gtk-3.css file to `~/.config/gtk-3.0/gtk.css` and gtk-4.css file to `~/.config/gtk-4.0/gtk.css`

- don't forget to install `adw-gtk-theme` - read the instructions in your notes repository in the `gtk-theming.md`

## MPV

Custom lua script, see the GitHub page:

[ModernZ](https://github.com/Samillion/ModernZ)

Thumbnails created by:

[ThumbFast](https://github.com/po5/thumbfast)

