{ pkgs }:

let
  basic = with pkgs; [
    coreutils
    curl
    findutils
    gnutar
    httpie
    tree
    unzip
    xz
    zip
    zstd
  ];

  basic_hyped = with pkgs; [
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
    yq-go
    xsv
  ];

  esTools = with pkgs; [
    deno 
  ];

  gitTools = (with pkgs; [
    difftastic
    git-crypt
  ] ++ (with gitAndTools; [ diff-so-fancy git-codeowners gitflow ]));

  networkTools = with pkgs; [
    dig
    nmap
    tshark
  ];

  nixTools = with pkgs; [
    fh
    nixfmt
    nixpkgs-fmt
  ];

  rustTools = with pkgs; [
    rustup
  ];
  
  securityTools = with pkgs; [
    certstrap
    cyberchef
    openssl
    openssh
    gnupg
    pinentry_mac
  ];

  shells = with pkgs; [
    bash
    zsh
    tmux
    zellij
  ];

in
  basic
  ++ basic_hyped
  ++ gitTools
  ++ darwinTools
  ++ editorTools
  ++ esTools
  ++ networkTools
  ++ nixTools
  ++ rustTools
  ++ securityTools
  ++ shells

