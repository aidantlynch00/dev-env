{
  flake.homeModules.alynch = {
    home.username = "alynch";
    home.homeDirectory = "/home/alynch";

    nix.settings = {
      allowed-users = [ "alynch" ];
      trusted-users = [ "alynch" ];
    };
  };
}
