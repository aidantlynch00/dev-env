{
  flake.homeModules.obsidian = { mkScripts, ... }: {
    programs.obsidian.enable = true;

    home.file = mkScripts { dir = ./obsidian/scripts; };
  };
}
