{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    borgbackup
    tldr
    libsecret
    unzip
    gnutar
    tmux
    btop
    vim
    wget
    curl
    git
    lm_sensors
    man-pages
  ];
}
