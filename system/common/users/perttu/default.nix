{ pkgs, ... }:
let
  systems = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPKIPf9KexBLaGjyn6ydyV3opUOA0TsTTXasxlZPyJmF"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG68e/3wA1WONkGrFadHB9NH1ka4uFOTJ4CLYkQc1IKN"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPNACa1uf71iVOkNZmMJwmmaHHmgAemzHos4UtBNSEZA"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHFBWHZJN4SJT+ARrioPZdDNNjNfucFD4/rHQO9T2fzx"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINHDfYPmi1G2NqOYSl4eQMruvYQHVZtfajrMluk4pA5n"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKJPPNtK8bsAF7JnQgV6wS8Va5o5U7FOii5Y18KvAfek"
  ];
in
{
  users = {
    users.perttu = {
      isNormalUser = true;
      description = "Perttu" + " " + "Nurmi";
      extraGroups = [
        "perttu"
        "wheel"
        "networkmanager"
        "audio"
        "kvm"
        "optical"
        "scanner"
        "video"
        "storage"
      ];

      openssh.authorizedKeys.keys = systems;
    };
  };

  users.users.perttu.packages = with pkgs; [
    magic-wormhole
    stow
    alacritty
    neovim
    just
    delta
    nixfmt
    nixfmt-tree
    deadnix
    trash-cli
    ripgrep
    eza
    bat
    fd
    lua
    asm-lsp
    codespell
    gotools
    stylua
    ruff
    pyright
    bash-language-server
    lua-language-server
    typescript-language-server
    rust-analyzer
    nixd
    nil
  ];

  # systemd.tmpfiles.rules = [
  #   "f+ /var/lib/AccountsService/users/perttu  0600 root root - [User]\\nIcon=/var/lib/AccountsService/icons/perttu\\n"
  #   "L+ /var/lib/AccountsService/icons/perttu  - - - - ${./face}"
  # ];
}
