{
  flake.modules.homeManager.confluence-mcp = {secrets, user, ...}: {
    home.file.".config/confluence-mcp/token".text = ''
      ${secrets.confluence.personal_access_token}
    '';

    home.file.".config/opencode/opencode.jsonc".text = builtins.toJSON {
      "$schema" = "https://opencode.ai/config.json";
      mcp.servers.confluence = {
        type = "local";
        command = [
          "/home/${user.username}/.local/lib/confluence-mcp/ConfluenceMcp"
        ];
        protocol = "legacy";
        environment = {
          CONFLUENCE_URL = secrets.confluence.url;
          CONFLUENCE_TOKEN = "{file:~/.config/confluence-mcp/token}";
        };
      };
    };
  };
}
