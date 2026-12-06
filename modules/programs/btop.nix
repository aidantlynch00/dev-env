{
  flake.homeModules.btop = {
    programs.btop = {
      enable = true;
      settings.color_theme = "current";
    };
  };
}
