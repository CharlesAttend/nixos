{
  config,
  pkgs,
  inputs,
  ...
}:

let
  unstable = import inputs.nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config.allowUnfree = true;
  };
in
{
  imports = [ ./bugfixes.nix ];

  environment.systemPackages = with pkgs; [
    kitty
    vivaldi
    vscode
    gparted
    vlc
    mixxx

    xournalpp
    # anytype
    sunsama
    unstable.notion-electron
    (pkgs.callPackage ./packages/claude.nix { })

    unstable.vesktop
    signal-desktop
    teams-for-linux
    unstable.beeper
    spotify
    mattermost-desktop

    pavucontrol
    bluetui
    ntfs3g
    android-tools
    # megasync
    ente-auth
    cura-appimage

    # nvim plugins
    nixfmt
    lazycommit
  ];
  services.tailscale = {
    enable = true;
  };
  nixpkgs.overlays = [
    (final: prev: {
      pavucontrol = prev.pavucontrol.overrideAttrs (oldAttrs: {
        postInstall = (oldAttrs.postInstall or "") + ''
          substituteInPlace $out/share/applications/org.pulseaudio.pavucontrol.desktop \
            --replace "Categories=AudioVideo;Audio;Mixer;GTK;Settings;X-XFCE-SettingsDialog;X-XFCE-HardwareSettings;" "" \
            --replace "Keywords=pavucontrol;PulseAudio;Microphone;Volume;Fade;Balance;Headset;Speakers;Headphones;Audio;Mixer;Output;Input;Devices;Playback;Recording;System Sounds;Sound Card;Settings;Preferences;" ""
        '';
      });
    })
  ];

  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = false; # Use program.ssh.start-agent

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  services = {
    playerctld.enable = true;
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    printing.enable = true;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.bluetooth.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.lilex
    nerd-fonts.droid-sans-mono
  ];
  programs.appimage = {
    enable = true;
    binfmt = true; # Allows running AppImages directly by double-clicking
  };
  programs.dconf.enable = true;
  programs.dconf.profiles = {
    user.databases = [
      {
        settings."org/gnome/desktop/interface".color-scheme = "prefer-light";
      }
    ];
  };
  qt.enable = true;

}
