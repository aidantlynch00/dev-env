{
  flake.homeModules.btop = {
    # "current" loads ~/.config/btop/themes/current.theme, which the
    # `theme` script renders (btop picks it up on restart).
    programs.btop = {
      enable = true;
      settings.color_theme = "current";
    };
  };
}
