{ lib, ... }:
{
  flake.homeModules.lib = {
    _module.args.mkScripts = { dir, prefix ? "" }:
      lib.mapAttrs' (name: _: lib.nameValuePair ".local/bin/${prefix}${name}" {
        source = dir + "/${name}";
        executable = true;
      }) (lib.filterAttrs (_: type: type == "regular") (builtins.readDir dir));
  };
}
