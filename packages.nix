{ pkgs }:

let
  basic = with pkgs; [
    coreutils
    findutils
    gawk
    gnutar
    tree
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
    tree-sitter
  ];

  esTools = with pkgs; [
    bun
  ];

  gitTools = with pkgs; [
    git-crypt
  ];

  httpTools = with pkgs; [
    curl
  ];

  networkTools = with pkgs; [
    dig
    dnsmasq
    nmap
  ];

  nixTools = with pkgs; [
    fh
    nixfmt
    nixfmt-tree
  ];

  pythonTools = with pkgs; [
    uv
  ];

  rustTools = with pkgs; [
    lldb
    rustup
  ];

  securityTools = with pkgs; [
    age
    openssl
    openssh
    gnupg
    pinentry_mac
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
++ httpTools
++ networkTools
++ nixTools
++ pythonTools
++ rustTools
++ securityTools
++ shells
