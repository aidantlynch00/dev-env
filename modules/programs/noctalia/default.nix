{ inputs, ... }: {
  flake.homeModules.noctalia = { mkScripts, pkgs, ... }:
  let
    communityPlugins = pkgs.applyPatches {
      name = "noctalia-community-plugins-patched";
      src = inputs.noctalia-community-plugins;
      patches = [
        ./patches/mango-displays-monitor-rule.patch
      ];
    };
  in
  {
    imports = [ inputs.noctalia.homeModules.default ];

    home.file = mkScripts { dir = ./scripts; };

    programs.noctalia = {
      enable = true;

      settings = {
        bar.default = {
          font_family = "Hack Nerd Font Mono";
          font_scale = 1;
          font_weight = 700;

          center = [ "group:g1" "spacer_spaces" ];
          concave_edge_corners = false;
          end = [ "tray" "group:g3" "group:g4" "group:g2" ];
          margin_ends = "10%";
          position = "top";
          radius = 8;
          radius_top_left = 0;
          radius_top_right = 0;
          shadow = false;
          start = [ "launcher" "workspaces" ];
          widget_spacing = 8;

          capsule_group = [
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g1";
              members = [ "temp" "cpu" "ram" ];
              opacity = 0.0;
              padding = 6.0;
              widget_spacing = 12;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g2";
              members = [ "notifications" "control-center" "session" ];
              opacity = 0.0;
              padding = 6.0;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g3";
              members = [ "network" "volume" "brightness" "battery" ];
              opacity = 0.0;
              padding = 6.0;
            }
            {
              accordion = false;
              accordion_direction = "end";
              border_width = 1.0;
              enabled = true;
              fill = "surface_container";
              id = "g4";
              members = [ "text_clock" "clock" ];
              opacity = 0.0;
              padding = 6.0;
              widget_spacing = 5;
            }
          ];
        };

        brightness.minimum_brightness = 0.05;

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

        lockscreen.transition = [ ];

        lockscreen_widgets = {
          enabled = true;
          schema_version = 2;
          widget_order = [
            "lockscreen-login-box@eDP-1"
            "lockscreen-widget-0000000000000001"
          ];

          grid = {
            cell_size = 16;
            major_interval = 4;
            visible = true;
          };

          widget = {
            "lockscreen-login-box@eDP-1" = {
              box_height = 70.0;
              box_width = 400.0;
              cx = 683.0;
              cy = 547.0;
              output = "eDP-1";
              placement_height = 768.0;
              placement_width = 1366.0;
              rotation = 0.0;
              type = "login_box";

              settings = {
                background_color = "surface_container";
                background_opacity = 0.88;
                background_radius = 12.0;
                center_password_text = false;
                input_opacity = 1.0;
                input_radius = 6.0;
                layout = "compact";
                show_caps_lock = true;
                show_keyboard_layout = true;
                show_login_button = true;
                show_media = true;
                show_media_controls = true;
                show_password_reveal = false;
                show_session_buttons = true;
                show_unlock_hint = false;
                show_weather = true;
              };
            };

            "lockscreen-widget-0000000000000001" = {
              box_height = 128.0;
              box_width = 304.0;
              cx = 683.0;
              cy = 272.0;
              output = "eDP-1";
              placement_height = 768.0;
              placement_width = 1366.0;
              rotation = 0.0;
              type = "clock";

              settings = {
                background = false;
                clock_style = "digital";
                font_family = "Hack Nerd Font Mono";
                shadow = false;
              };
            };
          };
        };

        osd.background_opacity = 1.0;

        shell.panel = {
          session_placement = "floating";
          session_position = "center";
        };

        theme = {
          mode = "dark";
          source = "community";
          community_palette = "Tokyo Night Storm";
          wallpaper_scheme = "m3-content";
        };

        wallpaper.enabled = true;

        widget = {
          cpu = {
            anchor = true;
            label_min_width = 24;
          };

          launcher = {
            custom_label = "";
            font_scale = 1.3;
            scale = 1.75;
            show_glyph = false;
          };

          network = {
            show_label = false;
          };

          spacer_spaces = {
            length = 24;
            type = "spacer";
          };

          text_clock = {
            custom_label = "";
            font_scale = 1.3;
            type = "text";
          };
        };

        plugins = {
          enabled = [ ];
          source = [
            {
              name = "official";
              kind = "path";
              location = "${inputs.noctalia-official-plugins}";
              enabled = true;
            }
            {
              name = "community";
              kind = "path";
              location = "${communityPlugins}";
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
