{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;

      # ANSI color names, so lazygit follows the terminal palette set by
      # `theme`.
      settings.gui.theme = {
        activeBorderColor = [ "green" ];
        inactiveBorderColor = [ "default" ];
        optionsTextColor = [ "blue" ];
        selectedLineBgColor = [ "blue" ];
        cherryPickedCommitBgColor = [ "cyan" ];
        markedBaseCommitBgColor = [ "cyan" ];
        unstagedChangesColor = [ "red" ];
      };
    };
  };
}
