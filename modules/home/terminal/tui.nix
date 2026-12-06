{ self, ... }:
{
  flake.homeModules.tui = { pkgs, ... }: {
    imports = with self.homeModules; [
      btop
      yazi
    ];

    home.packages = with pkgs; [
      caligula
      lazygit
      slides
    ];
  };
}
