{ self, ... }: {
  flake.homeModules.dev-tools = { pkgs, ... }: {
    imports = with self.homeModules; [
      git
      lazygit
      nvim
      zellij
    ];

    home.packages = with pkgs; [
      just
    ];
  };
}
