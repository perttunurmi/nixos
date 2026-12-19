{ ... }:
{
  services.nginx.virtualHosts."paperless.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:28981";
  };

  environment.etc."paperless-admin-pass".text = "admin";

  services.paperless = {
    enable = true;
    consumptionDirIsPublic = false;
    passwordFile = "/etc/paperless-admin-pass";
    dataDir = "/mnt/Data/paperless/";
    mediaDir = "/mnt/Data/paperless/media/";
    # address = "localhost";
    settings = {
      PAPERLESS_CONSUMER_IGNORE_PATTERN = [
        ".DS_STORE/*"
        "desktop.ini"
      ];
      PAPERLESS_OCR_LANGUAGE = "deu+eng+fin";
      PAPERLESS_OCR_USER_ARGS = {
        optimize = 1;
        pdfa_image_compression = "lossless";
      };
      PAPERLESS_URL = "https://paperless.nurmilab.xyz";
    };
  };
}
