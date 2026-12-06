{
  flake.homeModules.bat = {
    # The "ansi" theme makes bat follow the terminal palette set by `theme`.
    programs.bat = {
      enable = true;
      config.theme = "ansi";
    };
  };
}
