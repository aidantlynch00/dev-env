{ inputs, ... }:
{
  flake.homeModules.zj-handful = { pkgs, ... }:
  let
    zj-handful = inputs.zj-handful.packages.${pkgs.stdenv.hostPlatform.system}.default;
  in
  {
    home.packages = [
      zj-handful
    ];

    home.file.".local/bin/zj-handful.wasm" = {
      source = "${zj-handful}/bin/zj-handful.wasm";
      executable = true;
    };
  };
}
