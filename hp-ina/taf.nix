{ config, pkgs, ... }:

{
  security.pki.certificateFiles = [
    ./certs/bundle.crt
  ];
  environment.systemPackages = with pkgs; [
    kubectl
    kubelogin-oidc
    kubecolor
    lens
    kubernetes-helm

    awscli2

    (pkgs.callPackage ../packages/claude.nix { })
    bun
    nodejs_24
  ];
}
