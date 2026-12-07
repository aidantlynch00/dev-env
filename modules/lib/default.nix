{ lib, ... }:
{
  flake.homeModules.lib = {
    # Install every regular file under `dir` (recursively) into
    # ~/.local/bin/, preserving its path relative to `dir` (plus an
    # optional `prefix`). E.g. scripts/hooks/foo-theme installs to
    # ~/.local/bin/hooks/foo-theme.
    _module.args.mkScripts = { dir, prefix ? "" }:
      let
        collect = rel: path:
          lib.concatMap (name:
            let
              sub = if rel == "" then name else "${rel}/${name}";
              entry = path + "/${name}";
              type = (builtins.readDir path).${name};
            in
            if type == "directory" then
              collect sub entry
            else if type == "regular" then
              [ (lib.nameValuePair ".local/bin/${prefix}${sub}" {
                source = entry;
                executable = true;
              }) ]
            else
              [ ]
          ) (builtins.attrNames (builtins.readDir path));
      in
      lib.listToAttrs (collect "" dir);
  };
}
