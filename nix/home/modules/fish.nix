{ ... }:
{
  programs.fish = {
    enable = true;

    shellAbbrs = {
      vim = "nvim";
      vi = "nvim";
      ff = "fastfetch";
      cd = "z";
      ls = "eza --icons --group-directories-first";
      l = "eza --icons --long --group-directories-first --header --git";
      ll = "eza --icons --long --group-directories-first --header --git --inode --blocksize";
      la = "eza --icons --long --group-directories-first --header --git --inode --blocksize --all";
      lT = "eza --icons --tree --group-directories-first --all";
      lt = "eza --icons --tree --group-directories-first";
      cat = "bat --paging=never";
    };

    functions = {
      stop-yabai = ''
        set uid (id -u)
        launchctl bootout "gui/$uid/org.nixos.yabai" 2>/dev/null
        launchctl bootout "gui/$uid/org.nixos.skhd" 2>/dev/null
        launchctl bootout "gui/$uid/org.nixos.sketchybar" 2>/dev/null
        launchctl bootout "gui/$uid/org.nixos.jankyborders" 2>/dev/null
      '';
      start-yabai = ''
        set uid (id -u)
        for label in org.nixos.{yabai,skhd,sketchybar,jankyborders}
            launchctl bootout "gui/$uid/$label" 2>/dev/null
        end
        for label in yabai skhd sketchybar jankyborders
            for f in "/Library/LaunchAgents/org.nixos.$label.plist" "$HOME/Library/LaunchAgents/org.nixos.$label.plist"
                if test -f "$f"
                    launchctl bootstrap "gui/$uid" "$f" 2>/dev/null
                    break
                end
            end
        end
      '';
    };

    interactiveShellInit = ''
      # Homebrew PATH
      fish_add_path /opt/homebrew/bin

      # Environment
      set -gx EDITOR nvim
      set -gx VISUAL nvim
      set -e LS_COLORS

      # Vi keybindings
      set -g fish_key_bindings fish_vi_key_bindings

      # Atuin vi normal mode binding
      bind -M default k _atuin_bind_up
    '';
  };

  catppuccin.fish = {
    enable = true;
    flavor = "mocha";
  };
}
