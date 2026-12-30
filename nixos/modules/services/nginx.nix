{ config, lib, ... }:
let
  nginxCfg = config.services.nginx;
in
lib.mkIf nginxCfg.enable {
  services.nginx = {
    enableReload = true;
    clientMaxBodySize = "250m";
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    eventsConfig = ''
      worker_connections 8192;
    '';

    # Each connection may need two file descriptors (client + upstream).
    appendConfig = ''
      worker_rlimit_nofile 16384;
    '';
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
