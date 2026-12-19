{ ... }: {
  services.beszel.hub = {
    enable = true;
    # Requires this directory to be created
    # dataDir = /mnt/Data/beszel-hub;
    host = "127.0.0.1";
    port = 8090;
  };

  services.nginx.virtualHosts."beszel.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:8090";
  };
}
