{ pkgs, lib, username, ... }:
{
  imports = [
    ./configs.nix
    ./modules
  ];

  home.username = username;
  home.homeDirectory = lib.mkForce (builtins.toPath ("/Users/" + username));

  home.stateVersion = "24.11";

  xdg.enable = true;

  # home packages
  home.packages = with pkgs; [
    neovim
    bun
    nodejs
    fastfetch
    fd
    ripgrep
    tree
    dust
    jq
    luarocks
    cbonsai
    pi-coding-agent
    lua
    nmap
    podman
    zig
    rustup
    tailscale
    clock-rs
    fetch
    delta
    curl
    python3
    uv
    ffmpeg
    imagemagick
    glow
    nixd
    nixfmt
  ];

  catppuccin = {
    enable = true;
    autoEnable = false;
  };

  home.file.".hushlogin".text = "";

  programs.home-manager.enable = true;
}
