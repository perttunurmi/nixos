{ ... }:
{
  networking.firewall.allowedTCPPorts = [
    80
    443
  ];

  security.acme = {
    acceptTerms = true;
    defaults.email = "perttu.nurmi@gmail.com";
    certs = {
      "nurmilab.xyz" = {
        dnsProvider = "cloudflare";
        environmentFile = "/var/lib/acme/cloudflare.env";
        extraDomainNames = [ "*.nurmilab.xyz" ];
        webroot = null;
      };
    };
  };

  services.nginx = {
    enable = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;
    recommendedOptimisation = true;
    recommendedGzipSettings = true;
    recommendedUwsgiSettings = true;

    virtualHosts."nurmilab.xyz" = {
      forceSSL = true;
      useACMEHost = "nurmilab.xyz";
      locations."/" = {
        return = "200 '<html><body>It works</body></html>'";
        extraConfig = ''
          default_type text/html;
        '';
      };
    };
  };

  users.users.nginx.extraGroups = [ "acme" ];
}
