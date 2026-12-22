{ config, inputs, self, ... }:
let
  system = builtins.head config.systems;
in
{
  flake.homeConfigurations."alynch@chicane" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = inputs.nixpkgs.legacyPackages.${system};
    modules = with self.homeModules; [
      alynch
      full
      chicane
    ];
  };

  flake.homeModules.chicane = {
    programs.noctalia.settings = {
      lockscreen = {
        monitors = [ "eDP-1" ];
      };

      notification.monitors = [ "eDP-1" ];

      osd.monitors = [ "eDP-1" ];
    };

    wayland.windowManager.mango.settings = {
      monitor_rule = [
        "name:^eDP-1$,width:1366,height:768,refresh:60,x:0,y:0"
      ];
    };
  };
}
