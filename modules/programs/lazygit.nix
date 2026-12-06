{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;
      settings.gui.theme = {
        activeBorderColor = [ "green" ];
        inactiveBorderColor = [ "default" ];
        optionsTextColor = [ "blue" ];
        selectedLineBgColor = [ "white" ];
        selectedLineFgColor = [ "black" ];
        cherryPickedCommitBgColor = [ "cyan" ];
        cherryPickedCommitFgColor = [ "black" ];
        markedBaseCommitBgColor = [ "cyan" ];
        markedBaseCommitFgColor = [ "black" ];
        unstagedChangesColor = [ "red" ];
      };
    };
  };
}
