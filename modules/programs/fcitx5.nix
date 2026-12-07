{
  flake.homeModules.fcitx5 = { mkScripts, ... }: {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
    };

    home.file = mkScripts { dir = ./fcitx5/scripts; };
  };
}
