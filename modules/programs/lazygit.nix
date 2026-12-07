{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;
      settings.gui.theme = {
        activeBorderColor = [ "green" ];
        inactiveBorderColor = [ "default" ];
        optionsTextColor = [ "blue" ];
        selectedLineBgColor = [ "black" ];
        selectedLineFgColor = [
          "white"
          "bold"
        ];
        cherryPickedCommitBgColor = [ "cyan" ];
        cherryPickedCommitFgColor = [ "black" ];
        markedBaseCommitBgColor = [ "cyan" ];
        markedBaseCommitFgColor = [ "black" ];
        unstagedChangesColor = [ "red" ];
      };
    };
  };
}
