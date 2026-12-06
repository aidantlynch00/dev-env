{ self, ... }:
{
  flake.homeModules.desktop = { mkScripts, pkgs, ... }: {
    imports = with self.homeModules; [
      fcitx5
      foot
      ghostty
      mango
      noctalia
      obsidian
      theme
    ];

    home.file = mkScripts { dir = ./scripts; };

    home.packages = with pkgs; [
      grim
      slurp
      wl-clipboard
    ];
  };
}
