{ inputs, ... }: {
  flake.homeModules.mango = { config, pkgs, ... }:
  let
    mango = inputs.mangowm.packages.${pkgs.stdenv.hostPlatform.system}.mango;
  in
  {
    imports = [ inputs.mangowm.hmModules.mango ];

    wayland.windowManager.mango = {
      enable = true;
      package = (config.lib.nixGL.wrap mango);

      systemd = {
        enable = true;
        xdgAutostart = true;
      };

      bottomPrefixes = [ "source" ];
      settings = {
        # Window Effects
        blur = 1;
        blur_layer = 0;
        blur_optimized = 1;
        blur_params = {
          num_passes = 1;
          radius = 4;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.2;
        };

        shadows = 0;
        layer_shadows = 0;
        shadow_only_floating = 1;
        shadows_size = 10;
        shadows_blur = 15;
        shadows_position_x = 0;
        shadows_position_y = 0;

        border = {
          radius = 8;
          px = 2;
        };
        no_radius_when_single = 0;
        focused_opacity = 1;
        unfocused_opacity = 1;

        # Animations (supported types: zoom, slide)
        animations = 1;
        layer_animations = 1;
        animation = {
          fade_in = 1;
          fade_out = 1;
          type = {
            open = "slide";
            close = "slide";
          };

          duration = {
            move = 200;
            open = 200;
            tag = 200;
            close = 200;
          };

          curve = {
            open = "0.46,1.0,0.29,1";
            move = "0.46,1.0,0.29,1";
            tag = "0.46,1.0,0.29,1";
            close = "0.08,0.92,0,1";
          };
        };

        tag_animation_direction = 0;
        zoom = {
          initial_ratio = 0.3;
          end_ratio = 0.8;
        };

        fade_in_begin_opacity = 0.5;
        fade_out_begin_opacity = 0.8;

        # Window Behavior
        no_border_when_single = 0;
        focus = {
          on_activate = 0;
          cross_monitor = 0;
          cross_tag = 0;
        };
        enable_floating_snap = 1;
        snap_distance = 32;
        cursor_size = 24;
        drag_tile_to_tile = 1;

        # Scroller Layout
        scroller = {
          focus_center = 0;
          prefer_center = 0;
          structs = 16;
          ignore_proportion_single = 0;
          default_proportion_single = 1.0;
          default_proportion = 0.5;
          proportion_preset = "0.33,0.5,0.66,1.0";
        };
        edge_scroller_pointer_focus = 0;

        # Master-Stack Layout
        new_is_master = 1;
        default_master_factor = 0.55;
        default_master_count = 1;

        # Overview
        hotarea_size = 10;
        enable_hotarea = 0;

        # Tags
        tag_num = 9;
        tag_rule = [
          "id:1,layout_name:scroller"
          "id:2,layout_name:scroller"
          "id:3,layout_name:scroller"
          "id:4,layout_name:scroller"
          "id:5,layout_name:scroller"
          "id:6,layout_name:scroller"
          "id:7,layout_name:scroller"
          "id:8,layout_name:scroller"
          "id:9,layout_name:scroller"
        ];

        gap = {
          inner = {
            horizontal = 8;
            vertical = 8;
          };
          outer = {
            horizontal = 8;
            vertical = 8;
          };
        };

        scratchpad = {
          width_ratio = 0.8;
          height_ratio = 0.9;
        };

        # Input
        axis = {
          scroll_factor = 1.0;
          bind_apply_timeout = 100;
        };

        # Trackpad
        disable_trackpad = 0;
        trackpad = {
          scroll_factor = 1.0;
          natural_scrolling = 0;
          disable_while_typing = 1;
          left_handed = 0;
          middle_button_emulation = 0;
        };
        tap_to_click = 1;
        tap_and_drag = 1;
        drag_lock = 1;
        swipe_min_threshold = 1;

        # Mouse
        mouse = {
          natural_scrolling = 0;
          left_handed = 0;
        };

        sloppy_focus = 1;
        warp_cursor = 1;

        # Keyboard
        repeat = {
          rate = 35;
          delay = 400;
        };

        cursor_hide_on_keypress = 1;
        numlock_on = 0;
        xkb_rules_layout = "us";

        # Misc
        sync_obj_enable = 1; # can help with stutters when gaming
        allow_tearing = 1;

        key_mode = {
          default = {
            binds = [
              "CTRL+SUPER,q,quit"
              "CTRL+SUPER,w,setkeymode,window"
              "CTRL+SUPER,m,setkeymode,move"
              "CTRL+SUPER,r,setkeymode,resize"
              "CTRL+SUPER,s,setkeymode,settings"
              "CTRL+SUPER,l,setkeymode,layout"
            ];
          };
          common = {
            binds = [
              # switch to tag
              "SUPER,1,view,1,1" # synctag
              "SUPER,2,view,2,1"
              "SUPER,3,view,3,1"
              "SUPER,4,view,4,1"
              "SUPER,5,view,5,1"
              "SUPER,6,view,6,1"
              "SUPER,7,view,7,1"
              "SUPER,8,view,8,1"
              "SUPER,9,view,9,1"

              # brightness
              "NONE,XF86MonBrightnessUp,spawn_shell,noctalia msg brightness-up"
              "NONE,XF86MonBrightnessDown,spawn_shell,noctalia msg brightness-down"

              # volume
              "NONE,XF86AudioRaiseVolume,spawn_shell,noctalia msg volume-up"
              "NONE,XF86AudioLowerVolume,spawn_shell,noctalia msg volume-down"
              "NONE,XF86AudioMute,spawn_shell,noctalia msg volume-mute"

              # media
              "NONE,XF86AudioPlay,spawn_shell,noctalia msg media play"
              # "NONE,XF86AudioPause,spawn_shell,noctalia msg media pause"
              "NONE,XF86AudioNext,spawn_shell,noctalia msg media next"
              "NONE,XF86AudioPrev,spawn_shell,noctalia msg media previous"
            ];
          };
          window = {
            binds = [
              "NONE,Escape,setkeymode,default"

              # switch to tag
              "NONE,1,view,1,1" # synctag
              "NONE,2,view,2,1"
              "NONE,3,view,3,1"
              "NONE,4,view,4,1"
              "NONE,5,view,5,1"
              "NONE,6,view,6,1"
              "NONE,7,view,7,1"
              "NONE,8,view,8,1"
              "NONE,9,view,9,1"

              # switch window focus
              "NONE,h,focusdir,left"
              "NONE,j,focusdir,down"
              "NONE,k,focusdir,up"
              "NONE,l,focusdir,right"
              "NONE,Left,focusdir,left"
              "NONE,Down,focusdir,down"
              "NONE,Up,focusdir,up"
              "NONE,Right,focusdir,right"
              "NONE,n,focusstack,next"
              "NONE,p,focusstack,prev"

              "NONE,f,togglefullscreen"
              "NONE,i,minimized"
              "NONE,o,restore_minimized"
              "NONE,w,togglefloating"
              "SHIFT,w,toggle_all_floating"
            ];
          };
          move = {
            binds = [
              "NONE,Escape,setkeymode,default"

              # move window to tag
              "NONE,1,tag,1,1" # synctag
              "NONE,2,tag,2,1"
              "NONE,3,tag,3,1"
              "NONE,4,tag,4,1"
              "NONE,5,tag,5,1"
              "NONE,6,tag,6,1"
              "NONE,7,tag,7,1"
              "NONE,8,tag,8,1"
              "NONE,9,tag,9,1"

              # move window
              "NONE,h,move_client,left"
              "NONE,j,move_client,down"
              "NONE,k,move_client,up"
              "NONE,l,move_client,right"
              "NONE,Left,move_client,left"
              "NONE,Down,move_client,down"
              "NONE,Up,move_client,up"
              "NONE,Right,move_client,right"
              "NONE,n,exchange_stack_client,next"
              "NONE,p,exchange_stack_client,prev"
            ];
          };
          resize = {
            binds = [
              "NONE,Escape,setkeymode,default"
            ];
          };
          settings = {
            binds = [
              "NONE,Escape,setkeymode,default"

              "NONE,r,reload_config"
              "NONE,g,togglegaps"
              "NONE,s,spawn_shell,noctalia msg settings-open"
            ];
          };
          layout = {
            binds = [
              "NONE,Escape,setkeymode,default"

              "NONE,t,setlayout,tile"
              "NONE,f,setlayout,fair"
              "NONE,d,setlayout,dwindle"
              "NONE,m,setlayout,monocle"
              "NONE,s,setlayout,scroller"
              "NONE,p,switch_proportion_preset,"
              "NONE,n,switch_layout"
            ];
          };
        };

        # Key bindings
        bind = [
          # monitor switch
          # "CTRL+SUPER,h,focusmon,left"
          # "CTRL+SUPER,j,focusmon,down"
          # "CTRL+SUPER,k,focusmon,up"
          # "CTRL+SUPER,l,focusmon,right"
          # "CTRL+SUPER+SHIFT,h,tagmon,left"
          # "CTRL+SUPER+SHIFT,j,tagmon,down"
          # "CTRL+SUPER+SHIFT,k,tagmon,up"
          # "CTRL+SUPER+SHIFT,l,tagmon,right"

          # move window to tag
          "SUPER+SHIFT,1,tag,1,1" # synctag
          "SUPER+SHIFT,2,tag,2,1"
          "SUPER+SHIFT,3,tag,3,1"
          "SUPER+SHIFT,4,tag,4,1"
          "SUPER+SHIFT,5,tag,5,1"
          "SUPER+SHIFT,6,tag,6,1"
          "SUPER+SHIFT,7,tag,7,1"
          "SUPER+SHIFT,8,tag,8,1"
          "SUPER+SHIFT,9,tag,9,1"

          # switch window focus
          "SUPER,h,focusdir,left"
          "SUPER,j,focusdir,down"
          "SUPER,k,focusdir,up"
          "SUPER,l,focusdir,right"
          "SUPER,Left,focusdir,left"
          "SUPER,Down,focusdir,down"
          "SUPER,Up,focusdir,up"
          "SUPER,Right,focusdir,right"
          "SUPER,n,focusstack,next"
          "SUPER,p,focusstack,prev"

          # move window
          "SUPER+SHIFT,h,move_client,left"
          "SUPER+SHIFT,j,move_client,down"
          "SUPER+SHIFT,k,move_client,up"
          "SUPER+SHIFT,l,move_client,right"
          "SUPER+SHIFT,Left,move_client,left"
          "SUPER+SHIFT,Down,move_client,down"
          "SUPER+SHIFT,Up,move_client,up"
          "SUPER+SHIFT,Right,move_client,right"
          "SUPER+SHIFT,n,exchange_stack_client,next"
          "SUPER+SHIFT,p,exchange_stack_client,prev"

          # applications
          "SUPER,q,killclient"
          "SUPER,b,spawn,firefox"
          "SUPER,t,spawn,foot"
          "SUPER,s,spawn_shell,noctalia msg settings-open"
          "SUPER,space,spawn_shell,noctalia msg panel-toggle launcher"
        ];

        mousebind = [
          "SUPER,btn_left,moveresize,curmove"
          "SUPER,btn_right,moveresize,curresize"
        ];

        axisbind = [
          "SUPER,UP,viewtoleft,0"
          "SUPER,DOWN,viewtoright,0"
        ];

        window_rule = [
          "is_floating:1,width:0.6,height:0.6,offset_x:0,offset_y:0,app_id:window-picker"
        ];

        source_optional = [
          "~/.config/theme/mango.conf"
          "~/.config/mango/monitors.conf"
        ];
      };

      autostart_sh = ''
        noctalia &
      '';
    };
  };
}
