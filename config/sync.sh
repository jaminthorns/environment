source ../functions/config_functions.sh

copy asdf/config "$HOME"
copy elixir "$HOME"
copy fish/config "$HOME/.config/fish"
copy git/config "$HOME/.config/git"
copy github_cli "$HOME/.config/gh"
copy homebrew "$HOME"
copy lf/config "$HOME/.config/lf"
copy litecli "$HOME/.config/litecli"
copy obsidian "$(secret OBSIDIAN_VAULT_PATH)/.obsidian"
copy pgcli "$HOME/.config/pgcli"

if os_status mac-os; then
  copy code/settings "$HOME/Library/Application Support/Code/User"
  copy hammerspoon "$HOME/.hammerspoon"
fi

if os_status linux-desktop; then
  copy autostart "$HOME/.config/autostart"
  copy code/settings "$HOME/.config/Code/User"
  copy keymapper "$HOME/.config/keymapper"
  copy run_or_raise "$HOME/.config/run-or-raise"
  copy systemd/services "$HOME/.config/systemd/user"

  on_push vivaldi/preferences/push.sh "$HOME/.config/vivaldi/Default/Preferences"
  on_pull vivaldi/preferences/pull.sh "$HOME/.config/vivaldi/Default/Preferences"

  on_push dconf/push.sh
  on_pull dconf/pull.sh

  on_push gnome_extensions/push.sh
  on_pull gnome_extensions/pull.sh

  on_push flatpak/push.sh

  on_push systemd/enable_services.sh
fi

if os_status mac-os || os_status linux-desktop; then
  copy ghostty/config "$HOME/.config/ghostty"
fi

if os_status linux-wsl; then
  copy autohotkey "$APPDATA/Microsoft/Windows/Start Menu/Programs/Startup"
  copy code/settings "$APPDATA/Code/User"
  copy wezterm "$ProgramFiles/WezTerm"
fi

on_push asdf/push.sh
on_pull asdf/pull.sh

on_push cargo/push.sh
on_pull cargo/pull.sh

on_push code/extensions/push.sh
on_pull code/extensions/pull.sh

on_push cron/push.sh
on_pull cron/pull.sh

on_push fish/configure_tide.sh
