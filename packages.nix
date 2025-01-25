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

  darwinTools = with pkgs.darwin.apple_sdk.frameworks; [
    CoreServices
    Foundation
    Security
  ];

  editorTools = with pkgs; [
    jq
    television
    xsv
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
    tmux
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
