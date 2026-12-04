# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports = [
    ../base.nix
    ./hardware.nix
    ./homeserver.nix
    ./power_management.nix
    ./selfhost.nix
    ./boot.nix
    ./disk-config.nix
    ./nvidia.nix
    ./modules/dawarich.nix
    ./modules/immich.nix
    ./modules/hass.nix
    ./modules/traefik.nix
    ./modules/dyndns.nix
    ./modules/n8n.nix
    ./modules/minecraft.nix
    ./modules/webdav.nix
  ];
  networking.hostName = "homeserver";
  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
