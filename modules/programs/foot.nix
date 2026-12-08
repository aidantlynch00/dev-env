{
  flake.homeModules.foot = { mkScripts, ... }: {
    programs.foot = {
      enable = true;
      server.enable = true;

      settings = {
        main = {
          term = "xterm-256color";
          app-id = "foot";
          font = "Hack Nerd Font Mono:size=12";
          initial-color-theme = "dark";
          pad = "0x4x0x0";
          include = "~/.config/theme/foot.ini";
        };
        csd = {
          preferred = "none";
        };
        cursor = {
          style = "block";
          blink = "yes";
        };
        mouse = {
          hide-when-typing = "yes";
        };
      };
    };

    home.file = mkScripts { dir = ./foot/scripts; };
  };
}
