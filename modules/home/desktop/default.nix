{ self, ... }:
{
  flake.homeModules.desktop = {
    imports = with self.homeModules; [
      foot
      ghostty
      mango
      noctalia
    ];
  };
}
