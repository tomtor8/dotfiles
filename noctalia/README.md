# Noctalia config.toml

- copy the config.toml to `~/.config/noctalia`
- the marker `# @hypr-layout-switcher` is crucial for targeting the `sed` and `grep` commands
- `run-hyprland` and `run-umbriel` bash functions in `.bashrc` exploit this marker to correctly set up the plugin `maddingo/hypr-layout-switcher:toggle` in the Noctalia shell
- the correct section name of the plugin in the toml file, e.g. `[widget.toggle]` can be found in `~/.local/state/noctalia/settings.toml`
- different computers can have different config.toml files
