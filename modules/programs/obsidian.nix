{
  flake.homeModules.obsidian = {
    # No vaults and no defaultSettings.themes: the `theme` script remains
    # the source of truth, copying its CSS into each vault's
    # .obsidian/themes/dev-box/theme.css.
    programs.obsidian.enable = true;
  };
}
