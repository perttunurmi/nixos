{ ... }: {
  services.jellyfin = {
    enable = true;
    openFirewall = false;
    dataDir = "/mnt/Data/jellyfin/";
    cacheDir = "/mnt/Data/jellyfin/cache/";
  };

  services.nginx.virtualHosts."jellyfin.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:8096";
  };
}
