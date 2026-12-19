{ pkgs, ... }:
{
  services = {
    samba = {
      enable = true;
      package = pkgs.samba4Full;
      openFirewall = false;

      settings = {
        global = {
          "server smb encrypt" = "required";
          "server min protocol" = "SMB3_00";
          "workgroup" = "WORKGROUP";
          "security" = "user";
        };

        Samba = {
          "path" = "/mnt/Data/Samba";
          "writable" = "yes";
          "comment" = "Samba drive";
          "browsable" = "yes";
        };
      };
    };

    samba-wsdd = {
      enable = true;
      openFirewall = false;
    };

    avahi = {
      enable = true;
      publish.enable = true;
      publish.userServices = true;
      openFirewall = false;
    };
  };
}
