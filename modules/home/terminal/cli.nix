{ self, ... }:
{
  flake.homeModules.cli = { pkgs, ... }: {
    imports = with self.homeModules; [
      bat
      fzf
    ];

    home.packages = with pkgs; [
      duf
      dust
      jq
      just
      ripgrep
      skim
      tldr
      yq
    ];
  };
}
