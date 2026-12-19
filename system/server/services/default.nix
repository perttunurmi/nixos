{ ... }:
{
  imports = [
    ./nginx.nix
    # ./karakeep.nix
    ./beszel-hub.nix
    ./immich.nix
    ./paperless.nix
    ./postgresql.nix
    ./samba.nix
    ./rustdesk.nix
    ./docker.nix
    ./forgejo.nix
    ./jellyfin.nix
    # ./portainer.nix
  ];
}
