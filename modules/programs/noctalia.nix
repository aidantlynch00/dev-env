{ inputs, ... }: {
  flake.homeModules.noctalia = { pkgs, ... }: {
    imports = [ inputs.noctalia.homeModules.default ];

    programs.noctalia = {
      enable = true;

      settings = {
        bar.default = {
          font_family = "Hack Nerd Font Mono";
          font_scale = 1;
          font_weight = 700;
          position = "right";
        };

        control_center.shortcuts = [
          { type = "wifi"; }
          { type = "bluetooth"; }
          { type = "caffeine"; }
          { type = "nightlight"; }
          { type = "notification"; }
          { type = "audio"; }
        ];

        idle = {
          behavior_order = [ "lock" "screen-off" "lock-and-suspend" ];

          behavior = {
            lock = {
              action = "lock";
              enabled = true;
              timeout = 900.0;
            };

            lock-and-suspend = {
              action = "lock_and_suspend";
              enabled = true;
              timeout = 1800.0;
            };

            screen-off = {
              action = "screen_off";
              enabled = true;
              locked_timeout = 60.0;
              timeout = 960.0;
            };
          };
        };

        osd.background_opacity = 1.0;

        shell.panel = {
          session_placement = "floating";
          session_position = "center";
        };

        lockscreen.transition = [ ];

        theme = {
          mode = "dark";
          source = "community";
          community_palette = "Tokyo Night Storm";
        };

        wallpaper.enabled = false;

        plugins = {
          enabled = [ ];
          source = [
            {
              name = "official";
              kind = "path";
              location = "${inputs.noctalia-plugins}";
              enabled = true;
            }
          ];
        };
      };
    };

    nix.settings = {
      extra-substituters = [
        "https://noctalia.cachix.org"
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
}
