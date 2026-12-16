{
  flake.homeModules.nvim = { config, mkScripts, pkgs, ... }: let
    filePath = "${config.home.homeDirectory}/.dev-env/files/nvim";
  in
  {
    programs.neovim = {
      enable = true;
      package = pkgs.neovim-unwrapped;
      viAlias = true;
      vimAlias = true;
      defaultEditor = true;
      sideloadInitLua = true;
    };

    home.packages = with pkgs; [
      gcc
      cmake
      gnumake
      tree-sitter

      # LSP servers
      dotnet-sdk_11
      nodejs
      rustup
      clang-tools
      lua-language-server
      python3Packages.jedi-language-server
      bash-language-server
      typescript-language-server
      vscode-langservers-extracted
      roslyn-ls
    ];

    xdg.configFile."nvim" = {
      source = config.lib.file.mkOutOfStoreSymlink "${filePath}/.config/nvim";
    };

    xdg.mimeApps.defaultApplications = {
      "text/plain" = [ "nvim.desktop" ];
      "text/markdown" = [ "nvim.desktop" ];
      "text/x-markdown" = [ "nvim.desktop" ];
      "text/x-log" = [ "nvim.desktop" ];
    };

    home.file = mkScripts { dir = ./nvim/scripts; };
  };
}
