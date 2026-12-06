{
  flake.homeModules.theme = { config, lib, mkScripts, pkgs, ... }: {
    xdg.dataFile = {
      "theme/themes".source = ./assets/themes;
      "theme/templates".source = ./assets/templates;
      "theme/wallpapers".source = ./assets/wallpapers;
    };

    home.file = mkScripts { dir = ./scripts; };
    home.packages = [ pkgs.gawk ];

    # GTK follows the runtime-generated ~/.config/theme/gtk.css.
    gtk = let
      extraCss = ''
        @import url("file://${config.home.homeDirectory}/.config/theme/gtk.css");
      '';
    in {
      enable = true;
      theme = {
        name = "Adwaita";
        package = pkgs.gnome-themes-extra;
      };
      iconTheme = {
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };
      font = {
        name = "Hack Nerd Font";
        size = 12;
      };
      gtk3.extraCss = extraCss;
      gtk4.extraCss = extraCss;
    };

    # Qt follows the runtime-generated ~/.config/theme/qtengine.colors via
    # a static qtengine config pointing at it.
    qt = {
      enable = true;
      platformTheme = {
        name = "qtengine";
        package = pkgs.qtengine;
      };
    };

    xdg.configFile."qtengine/config.json".text = builtins.toJSON {
      colorScheme = "${config.home.homeDirectory}/.config/theme/qtengine.colors";
    };

    home.sessionVariables.THEME_FCITX5_DEFAULT = "${config.i18n.inputMethod.package}/share/fcitx5/themes/default";

    # Bootstrap tokyo-night when no theme state exists
    home.activation.themeBootstrap =
      lib.hm.dag.entryAfter [ "linkGeneration" ] ''
        # The activation PATH has coreutils/sed/grep/jq but no awk; the
        # profile (which now carries gawk) does.
        export PATH="$HOME/.nix-profile/bin:$PATH"
        if [ ! -f "$HOME/.local/state/theme/current" ]; then
          "$HOME/.local/bin/theme" set tokyo-night || true
        fi
      '';
  };
}
