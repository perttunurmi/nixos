{
  config,
  secrets,
  ...
}:
let
  hostName = config.networking.hostName;
  envFile = "${secrets}/hosts/${hostName}/beszel-agent.age";
in
{
  assertions = [
    {
      assertion = builtins.pathExists envFile;
      message = "Missing Beszel agent secret for host ${hostName}: ${envFile}";
    }
  ];

  age.secrets.beszel-agent.file = envFile;

  services.beszel.agent = {
    enable = true;
    smartmon.enable = true;
    environmentFile = config.age.secrets.beszel-agent.path;
    openFirewall = false;
  };
}
