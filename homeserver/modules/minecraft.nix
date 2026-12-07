{
  config,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    pkgs.jdk21
  ];

  services.traefik = {
    staticConfigOptions = {
      entryPoints = {
        minecraft = {
          address = ":25565";
        };
      };
    };

    dynamicConfigOptions.tcp = {
      routers = {
        minecraft = {
          entryPoints = [ "minecraft" ];
          service = "minecraft";
          rule = "HostSNI(`*`)";
        };
      };

      services = {
        minecraft.loadBalancer.servers = [
          { address = "127.0.0.1:25566"; }
        ];
      };
    };

    dynamicConfigOptions.http = {
      routers = {
        dynmap = {
          entryPoints = [ "websecure" ];
          service = "dynmap";
          rule = "Host(`minecraft.charles.vin`)";
          tls.certResolver = "letsencrypt";
        };
      };

      services = {
        dynmap.loadBalancer.servers = [
          { url = "http://localhost:8100"; }
        ];
      };
    };
  };
  networking.firewall.allowedTCPPorts = [ 25565 ];
}
