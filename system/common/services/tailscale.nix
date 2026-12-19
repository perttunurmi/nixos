{ config, lib, ... }:
{
  services.tailscale.enable = lib.mkDefault true;

  networking.nftables.enable = lib.mkDefault true;
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  # Allow the Tailscale UDP port through the firewall.
  networking.firewall.allowedUDPPorts = [ config.services.tailscale.port ];
  networking.firewall.checkReversePath = lib.mkDefault "loose";

  # 2. Force tailscaled to use nftables (Critical for clean nftables-only
  # systems) This avoids the "iptables-compat" translation layer issues.
  systemd.services.tailscaled.serviceConfig.Environment = [
    "TS_DEBUG_FIREWALL_MODE=nftables"
  ];

  boot.kernel.sysctl = lib.mkDefault {
    "net.ipv4.ip_forward" = 1;
    "net.ipv4.conf.all.src_valid_mark" = 1;
    "net.ipv6.conf.all.forwarding" = 1;
  };

  # 3. Optimization: Prevent systemd from waiting for network online (Optional
  # but recommended for faster boot with VPNs)
  systemd.network.wait-online.enable = lib.mkDefault false;
  boot.initrd.systemd.network.wait-online.enable = lib.mkDefault false;
  systemd.services.NetworkManager-wait-online.wantedBy = lib.mkForce [ ];
}
