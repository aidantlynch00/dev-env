{
  flake.homeModules.xdg = {
    xdg = {
      enable = true;
      autostart.enable = true;
      mimeApps.enable = true;

      userDirs = {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;

        projects = null;
        publicShare = null;
        templates = null;
      };
    };
  };
}
