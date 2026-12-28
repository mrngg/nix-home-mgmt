{ lib, pkgs }:

let
  inherit (pkgs.stdenv.hostPlatform) isDarwin;

  basic = with pkgs; [
    coreutils
    findutils
    gawk
    gnutar
    unzip
    xz
    zip
    zstd
  ];

  basicHyped = with pkgs; [
    bat
    eza
    fd
    ripgrep
  ];

  cTools = with pkgs; [
    zig
  ];

  editorTools = with pkgs; [
    jq
    yq-go
  ];

  esTools = with pkgs; [
    bun
  ];

  gitTools = with pkgs; [
    git-crypt
  ];

  goTools = with pkgs; [
    go
  ];

  httpTools = with pkgs; [
    curl
  ];

  networkTools = with pkgs; [
    dig
    dnsmasq
    nmap
  ];

  pythonTools = with pkgs; [
    uv
  ];

  rustTools = with pkgs; [
    lldb
    rustup
  ];

  securityTools =
    with pkgs;
    [
      age
      openssl
    ]
    # Linux uses the distribution's ssh, which understands its own /etc/ssh/ssh_config
    ++ lib.optionals isDarwin [ openssh ]
    ++ [ gnupg ]
    # Linux gets its pinentry from services.gpg-agent in home.nix
    ++ lib.optionals isDarwin [ pinentry_mac ]
    ++ [
      sops
      vulnix
    ];

  shells = with pkgs; [
    bash
  ];

in
basic
++ basicHyped
++ cTools
++ editorTools
++ esTools
++ gitTools
++ goTools
++ httpTools
++ networkTools
++ pythonTools
++ rustTools
++ securityTools
++ shells
