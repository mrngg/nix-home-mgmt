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

  darwinTools = with pkgs; [
    apple-sdk_27
  ];

  editorTools = with pkgs; [
    jq
    yq-go
    television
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
    httpie
    wget
  ];

  networkTools = with pkgs; [
    dig
    dnsmasq
    nmap
    rustscan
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
++ darwinTools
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
