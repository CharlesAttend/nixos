{
  config,
  lib,
  pkgs,
  inputs,
  ...
}:

{
  sops.secrets.webdav = {
    sopsFile = ../../secrets/webdav.env;
    format = "dotenv";
  };
  services.webdav = {
    enable = true;
    environmentFile = config.sops.secrets.webdav.path;
    settings = {
      address = "127.0.0.1";
      port = 8080;
      directory = "/mnt/data/webdav";
      debug = true;
      users = [
        {
          username = "{env}WEBDAV_PHONE_USERNAME";
          password = "{env}WEBDAV_PHONE_PASSWORD";
          permissions = "CRUD";
          directory = "/mnt/data/webdav/phone_backups";
        }
      ];
    };
  };
  services.traefik = {
    dynamicConfigOptions.http = {
      routers = {
        webdav = {
          entryPoints = [ "websecure" ];
          service = "webdav";
          rule = "Host(`webdav.home.charles.vin`)";
          tls.certResolver = "letsencrypt";
        };
      };

      services = {
        webdav.loadBalancer.servers = [
          { url = "http://localhost:${toString config.services.webdav.settings.port}"; }
        ];
      };
    };
  };
}
