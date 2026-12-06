{
  flake.homeModules.scripts = { mkScripts, ... }: {
    xdg.localBinInPath = true;
    home.file = mkScripts { dir = ./scripts; };
  };
}
