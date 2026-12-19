{ username, ... }:
{
  virtualisation = {
    docker = {
      enable = true;
      autoPrune = {
        enable = true;
        flags = [
          "--all"
        ];
      };
    };

    oci-containers.backend = "docker";
  };

  users.users.${username}.extraGroups = [
    "docker"
  ];
}
