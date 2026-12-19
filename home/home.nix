{
  username,
  desktop,
  server,
  lib,
  ...
}:
{
  imports =  if !server then [
    ./users/${username}/default.nix
    ./common/default.nix
  ]
  ++ (lib.optionals desktop [ ./desktop/default.nix ]) 
  else [
    ./common/default.nix
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "25.05";
  };

  home.sessionPath = [ ];

  programs.home-manager.enable = true;
}
