{ config, lib, inputs, self, ... }:
let
  system = builtins.head config.systems;
in
{
  flake.homeConfigurations."alynch@alynch-ud1" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.${system};
    modules = with self.homeModules; [
      work
      alynch
      alynch-ud1
    ];
  };

  flake.homeModules."alynch-ud1" = { config, ... }: {
    programs.git.settings.user = {
      name = lib.mkForce "Aidan Lynch";
      email = lib.mkForce "Aidan.Lynch@intusurg.com";
    };

    # use host nvidia drivers
    nixpkgs.config.nvidia.acceptLicense = true;
    targets.genericLinux = {
      enable = true;
      gpu.nvidia = {
        enable = true;
        version = "550.120";
        sha256 = "sha256-gBkoJ0dTzM52JwmOoHjMNwcN2uBN46oIRZHAX8cDVpc=";
      };
    };
  };
}
