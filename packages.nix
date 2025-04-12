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
    apple-sdk_15
  ];

  editorTools = with pkgs; [
    jq
    television
    yazi
    yq-go
  ];

  esTools = with pkgs; [ deno ];

  gitTools = with pkgs; [
    difftastic
    git-crypt
  ];

  hcTools = with pkgs; [ packer ];

  httpTools = with pkgs; [
    curl
    httpie
  ];

  networkTools = with pkgs; [
    dig
    dnsmasq
    nmap
    rustscan
    tshark
  ];

  nixTools = with pkgs; [
    fh
    nixfmt-rfc-style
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
    cfssl
    openssl
    openssh
    gnupg
    pinentry_mac
    sops
    vulnix
  ];

  shells = with pkgs; [
    bash
    zsh
    zellij
  ];

in
basic
++ basicHyped
++ darwinTools
++ editorTools
++ esTools
++ gitTools
++ hcTools
++ httpTools
++ networkTools
++ nixTools
++ pythonTools
++ rustTools
++ securityTools
++ shells
