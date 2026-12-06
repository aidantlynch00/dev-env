{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;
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
