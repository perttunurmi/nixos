{ ... }:
{
  services.rustdesk-server = {
    enable = true;
    openFirewall = false;
    signal = {
      enable = true;
      relayHosts = [ "rustdesk.nurmilab.xyz" ];
    };
  };

  services.nginx.virtualHosts."rustdesk.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:21117";
  };
}
