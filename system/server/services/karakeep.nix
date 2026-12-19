{ ... }:
{
  services.nginx.virtualHosts."karakeep.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:3075";
  };

  services.karakeep = {
    enable = true;
    extraEnvironment = {
      PORT = "3075";
    };
  };
}
