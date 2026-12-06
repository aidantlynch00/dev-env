{ self, ... }:
{
  flake.homeModules.desktop = {
    imports = with self.homeModules; [
      fcitx5
      foot
      ghostty
      mango
      noctalia
      obsidian
      theme
    ];
  };
}
