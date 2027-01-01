{ pkgs, ... }:
{
  programs.nix-ld = {
    enable = true;

    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      zstd
      openssl
      curl
      libsecret
      glib
    ];
  };

  programs.appimage.enable = true;
  services.envfs.enable = true;
}
