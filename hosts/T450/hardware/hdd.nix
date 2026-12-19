{...} : {
  fileSystems."/mnt/Data" = {
    device = "/dev/disk/by-uuid/78ff6711-8b0e-42ae-a206-c3de92e5f33b";
    fsType = "ext4";
    options = [
      "defaults"
      "nofail" # Critical: Server will still boot if the drive is unplugged
      "x-systemd.automount" # Mounts the drive on-demand when accessed
      "x-systemd.idle-timeout=10min" # Optional: Unmounts after 10 mins of inactivity to save power/wear
    ];
  };

  services.beszel.agent = {
    smartmon = {
      enable = true;
      deviceAllow = [
        "/dev/sda"
        "/dev/sdb"
      ];
    };
  };

  services.smartd = {
    enable = true;
    devices = [
      {
        device = "/dev/sda";
      }
      {
        device = "/dev/sdb";
        options = "-d removable";
      }
    ];
  };
}
