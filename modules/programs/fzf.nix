{
  flake.homeModules.fzf = {
    programs.fzf = {
      enable = true;
      enableBashIntegration = true;
      historyWidget.bash.options = [ "--height 7" ];
      # ANSI indices, so fzf follows the terminal palette set by `theme`.
      colors = {
        fg = "7";
        bg = "0";
        hl = "4";
        "fg+" = "15";
        "bg+" = "8";
        "hl+" = "6";
        prompt = "4";
        pointer = "5";
        marker = "2";
        spinner = "6";
        border = "8";
      };
    };
  };
}
