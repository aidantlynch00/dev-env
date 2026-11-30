{ inputs, ... }: {
  flake.homeModules.noctalia = { pkgs, ... }: {
    imports = [ inputs.noctalia.homeModules.default ];

    programs.noctalia = {
      enable = true;

      settings = {
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Tokyo-Night";
        };

        plugins = {
          enabled = [ ];
          source = [
            {
              name = "official";
              kind = "path";
              location = "${inputs.noctalia-plugins}";
              enabled = true;
            }
          ];
        };
      };
    };

    nix.settings = {
      extra-substituters = [
        "https://noctalia.cachix.org"
      ];

      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
}
