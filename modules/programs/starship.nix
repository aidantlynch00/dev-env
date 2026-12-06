{
  flake.homeModules.starship = {
    programs.starship.enable = true;

    # ANSI indices only, so the prompt follows the terminal palette set
    # by `theme` instead of pinning hex colors.
    xdg.configFile."starship.toml" = {
      text = ''
        format = """
        [](fg:8)\
        $username\
        $hostname\
        [](fg:8 bg:4)\
        $directory\
        [](fg:4 bg:8)\
        $git_branch\
        [](fg:8)\
        \n\
        $character
        """

        [username]
        disabled = false
        show_always = true
        format = "[ $user](fg:15 bg:8)"

        [hostname]
        disabled = false
        ssh_only = false
        format = "([@$hostname](fg:15 bg:8))"

        [directory]
        truncation_length = 3
        truncation_symbol = "…/"
        truncate_to_repo = false
        format = "[ $path](fg:15 bg:4)"

        [git_branch]
        format = "([ $symbol$branch](fg:12 bg:8))"
      '';
    };
  };
}
