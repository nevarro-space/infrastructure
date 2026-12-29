{ nixpkgs, mineshspc, ... }:
let
  system = "x86_64-linux";
in
{
  meta = {
    description = "Nevarro Infrastructure";

    nixpkgs = import nixpkgs {
      inherit system;
      config.permittedInsecurePackages = [ "olm-3.2.16" ];
      overlays = [
        (self: super: { inherit (mineshspc.packages.${system}) mineshspc; })
      ];
    };
  };

  defaults =
    { config, ... }:
    {
      imports = [ ./modules ];

      deployment.replaceUnknownProfiles = true;

      system.stateVersion = "26.11";

      swapDevices = [
        {
          device = "/var/swapfile";
          size = 4096;
        }
      ];

      services.logrotate.enable = true;
    };

  monitoring = {
    deployment = {
      targetHost = "monitoring.nevarro.space";
      tags = [
        "hetzner"
        "ashburn"
      ];
    };

    imports = [ ./hosts/monitoring ];
  };

  matrix = {
    deployment = {
      targetHost = "matrix.nevarro.space";
      tags = [
        "hetzner"
        "ashburn"
      ];
    };

    imports = [ ./hosts/matrix ];
  };

  mineshspc = {
    deployment = {
      targetHost = "mineshspc.com";
      tags = [
        "hetzner"
        "ashburn"
      ];
    };

    imports = [ ./hosts/mineshspc ];
  };
}
