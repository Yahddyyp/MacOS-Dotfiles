{ config, pkgs, ... }:
{
  programs.gh.gitCredentialHelper.enable = false;

  programs.git = {
    enable = true;

    ignores = [
      ".DS_Store"
      ".env"
      "*.local"
      "*.key"
      ".venv/"
    ];

    settings = {
      user = {
        name = "Yahddyyp";
        email = "yahddyyp+gh@gmail.com";
      };

      init.defaultBranch = "main";

      core = {
        editor = "nvim";
        pager = "hunk pager";
      };

      interactive.diffFilter = "delta --color-only";

      delta = {
        navigate = true;
        line-numbers = true;
        features = "catppuccin-mocha";
      };

      push.autoSetupRemote = true;

      credential.helper = "osxkeychain";

      credential."https://github.com".helper = [
        ""
        "${config.programs.gh.package}/bin/gh auth git-credential"
      ];

      credential."https://gist.github.com".helper = [
        ""
        "${config.programs.gh.package}/bin/gh auth git-credential"
      ];
    };

    includes = [
      {
        path = "${config.catppuccin.sources.delta}/catppuccin.gitconfig";
      }
    ];
  };
}
