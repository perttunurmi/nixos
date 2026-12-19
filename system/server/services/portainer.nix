{ ... }: {
  services.nginx.virtualHosts."portainer.nurmilab.xyz" = {
    forceSSL = true;
    useACMEHost = "nurmilab.xyz";
    locations."/".proxyPass = "http://127.0.0.1:8000";
  };

  # Define Portainer using the Docker OCI Containers backend
  virtualisation.oci-containers = {
    containers.portainer = {
      image = "portainer/portainer-ce:latest";
      ports = [
        "8000:8000"
        "9443:9443"
      ];
      volumes = [
        "/var/run/docker.sock:/var/run/docker.sock"
        # Host directory bind mount instead of a named volume
        "/var/lib/portainer:/data"
      ];
      extraOptions = [ "--restart=always" ];
    };
  };
}
