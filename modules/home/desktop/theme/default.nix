{
  flake.homeModules.theme = { config, lib, mkScripts, pkgs, ... }: {
    # Vendored v4 theme assets: 24 themes (colors.toml only), all 101
    # wallpaper stills, and the templates the `theme` script renders from.
    # Installed as plain data files; the active theme is runtime state
    # owned by the script, not by Nix.
    xdg.dataFile = {
      "theme/themes".source = ./assets/themes;
      "theme/templates".source = ./assets/templates;
      "theme/wallpapers".source = ./assets/wallpapers;
    };

    home.file = mkScripts { dir = ./scripts; };

    # The theme scripts are POSIX sh + awk; guarantee an awk in the profile
    # instead of relying on the host system providing one in PATH.
    home.packages = [ pkgs.gawk ];

    # GTK follows the runtime-generated ~/.config/theme/gtk.css.
    gtk = {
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
      gtk3.extraCss = ''
        @import url("file://${config.home.homeDirectory}/.config/theme/gtk.css");
      '';
      gtk4.extraCss = ''
        @import url("file://${config.home.homeDirectory}/.config/theme/gtk.css");
      '';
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

    # Where the `theme` script copies the candidate-window glyphs from.
    home.sessionVariables.THEME_FCITX5_DEFAULT =
      "${config.i18n.inputMethod.package}/share/fcitx5/themes/default";

    # First run only: bootstrap tokyo-night when no theme state exists.
    # The generated ~/.config/theme/* files are ordinary runtime state, so
    # they survive later `home-manager switch` runs untouched.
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
