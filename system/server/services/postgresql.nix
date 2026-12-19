{ pkgs, ... }:
{
  services.postgresql = {
    enable = true;
    package = pkgs.postgresql_17;

    # Where data lives (default is /var/lib/postgresql/<version>)
    dataDir = "/mnt/Data/postgresql/17";

    # Create databases and users declaratively
    ensureDatabases = [ "mytest" ];
    ensureUsers = [
      {
        name = "mytest";
        ensureDBOwnership = true;
      }
    ];
  };
}
