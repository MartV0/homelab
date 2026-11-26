{ pkgs, pkgs-unstable, username, ... }:

{
  environment.systemPackages = with pkgs; [
    sqlite
    jq

    # terminal/shell stuff
    btop
    bc
    cowsay
    eza
    dig # dns lookup
    fish
    fortune-kind
    fzf
    gdb
    gnumake
    mlocate
    lolcat
    pstree
    ranger
    inetutils
    zoxide
    zsh

    # dev stuff
    dotnet-sdk # maybe install more version
    neovim
    # nvim dependecies
    ripgrep
    fd
    gcc
    deno # Used by peek.nvim
    nodejs
    python315
    cargo
    rustc

    # tools/utilities
    btrfs-progs
    cron
    rar
    rclone
    stow
    unrar
    zip
    unzip # also for mason.nvim

    ntfs3g # ntfs support

    # language servers:
    bash-language-server
    csharp-ls
    haskell-language-server
    lua-language-server
    nil
    pyright
    rust-analyzer
    typescript-language-server
    vue-language-server
    texlab

    # formatters/linters
    black
    python313Packages.flake8
    eslint
    rustfmt
  ] ++ [ 
    pkgs-unstable.prettier
  ];

  programs.tmux = {
    enable = true;
    clock24 = true;
  };

  users.users."${username}" = {
    extraGroups = [ "mlocate" ];
  };

  users.groups = {
    mlocate = {};
  };
}
