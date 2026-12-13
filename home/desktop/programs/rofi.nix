{
  pkgs,
  lib,
  ...
}:
{
  programs.rofi = {
    enable = true;

    plugins = with pkgs; [
      rofi-emoji
      rofi-power-menu
      rofi-calc
    ];

    settings = {
      modes = [
        "drun"
        "window"
        "emoji"
        "calc"
      ];

      font = lib.mkForce "${pkgs.nerd-fonts.fira-mono} 14";
    };
  };
}
