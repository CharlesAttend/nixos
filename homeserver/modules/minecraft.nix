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

  networking.firewall.allowedTCPPorts = [
    25565
  ];
}
