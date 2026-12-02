{
  flake.homeModules.bash = {
    programs.bash = {
      enable = true;
      shellAliases = {
        ls = "ls --color=auto";
        grep = "grep --color=auto";
        lg = "lazygit";
      };

      initExtra = ''
        source ~/.local/bin/hm-session-vars

        for script in $HOME/.bashrc.d/*; do
          if [ -x "$script" ]; then
            source $script
          fi
        done
      '';
    };
  };
}
