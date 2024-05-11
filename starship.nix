{ lib, pkgs }:

{
  enable = true;
  enableZshIntegration = true;
  package = pkgs.starship;
  settings = {
    add_newline = false;
    right_format = lib.concatStrings [
      "$time"
    ];
    battery = {
      full_symbol = "🔋 ";
      charging_symbol = "⚡️ ";
      discharging_symbol = "💀 ";
    };
    git_branch = { symbol = "🌱 "; };
    git_commit = {
      commit_hash_length = 4;
      tag_symbol = "🔖 ";
    };
    git_state = {
      format = "[($state($progress_current of $progress_total))]($style) ";
      cherry_pick = "[🍒 PICKING](bold red)";
    };
    git_status = {
      conflicted = "🏳";
      ahead = "🏎💨";
      behind = "😰";
      diverged = "😵";
      untracked = "🤷";
      stashed = "📦";
      modified = "📝";
      staged = "[++($count)](green)";
      renamed = "👅";
      deleted = "🗑";
    };
    hostname = {
      disabled = true;
      ssh_only = false;
      format = "on [work-box](bold red) ";
    };
    nix_shell = {
      disabled = true;
      impure_msg = "[impure shell](bold red)";
      pure_msg = "[pure shell](bold green)";
      format = "via [☃️ $state( ($name))](bold blue) ";
    };
    "$schema" = "https://starship.rs/config-schema.json";
    username = {
      disabled = true;
      show_always = true;
      style_user = "white bold";
      style_root = "black bold";
      format = "[$user]($style) ";
    };
    time = {
      disabled = false; 
      use_12hr = false;
      format = "($time) ($style)";
    };
  };
}

