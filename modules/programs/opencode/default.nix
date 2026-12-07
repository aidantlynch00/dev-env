{
  flake.homeModules.opencode = { mkScripts, ... }: {
    programs.opencode = {
      enable = true;

      mutableSettings = true;
      settings = {
        update = "disable";

        providers.openrouter = {
          models = { };
        };

        mcp.servers = {
          github = {
            type = "remote";
            url = "https://api.githubcopilot.com/mcp";
            oauth = false;
            headers.Authorization = "Bearer {env:GITHUB_PAT}";
          };
          brave = {
            type = "local";
            command = [ "npx" "@brave/brave-search-mcp-server" "--transport" "stdio" ];
          };
        };

        agents = {
          plan.permissions = [
            { action = "brave_web_search"; resource = "*"; effect = "allow"; }
            { action = "github_*"; resource = "*"; effect = "allow"; }
          ];

          build.permissions = [
            { action = "brave_web_search"; resource = "*"; effect = "allow"; }
            { action = "github_*"; resource = "*"; effect = "allow"; }
          ];
        };

        permissions = [
          { action = "shell"; resource = "*"; effect = "ask"; }
          { action = "brave_*"; resource = "*"; effect = "ask"; }
          { action = "websearch"; resource = "*"; effect = "deny"; }
          { action = "external_directory"; resource = "*"; effect = "ask"; }
        ];
      };

      cli = {
        theme = {
          name = "system";
          mode = "system";
        };
      };

      agents = ./agents;
      commands = ./commands;
    };

    home.shellAliases.oc = "opencode";
    home.file = (mkScripts { dir = ./scripts; }) // {
      ".bashrc.d/opencode.sh" = {
        source = ./opencode.sh;
        executable = true;
      };
    };
  };
}
