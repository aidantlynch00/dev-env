{ self, ... }:
{
  flake.homeModules.desktop = { mkScripts, pkgs, ... }: {
    imports = with self.homeModules; [
      fcitx5
      foot
      ghostty
      luciole
      mango
      noctalia
      obsidian
      theme
    ];

    home.file = mkScripts { dir = ./scripts; };

    home.packages = with pkgs; [
      chafa
      grim
      slurp
      wl-clipboard
      wlr-randr
      wdisplays
      wl-mirror
    ];
  };
}
