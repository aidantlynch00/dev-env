{
  flake.homeModules.fcitx5 = {
    # Provides the package, session variables (GTK_IM_MODULE,
    # QT_IM_MODULE, XMODIFIERS), and the systemd user service.
    # i18n.inputMethod.fcitx5.themes stays unset: the `theme` script owns
    # the active fcitx5 theme in ~/.local/share/fcitx5/themes/dev-box.
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
    };
  };
}
