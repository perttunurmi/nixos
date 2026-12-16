{ ... }: {
  services.beszel.agent = {
    enable = true;
    smartmon.enable = true;
    environmentFile = /home/perttu/.beszel-agent;
    openFirewall = true;
  };
}
