# This is your system's configuration file.
# Use this to configure your system environment (it replaces /etc/nixos/configuration.nix)
{
  inputs,
  lib,
  config,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    # If you want to use modules your own flake exports (from modules/nixos):
    inputs.self.nixosModules.core-packages
    inputs.self.nixosModules.gnome
    inputs.self.nixosModules.gnome-xrdp
    inputs.self.nixosModules.locale
    inputs.self.nixosModules.input-method
    inputs.self.nixosModules.firefox
    # inputs.self.nixosModules.firefox-overrides
    inputs.self.nixosModules.chromium
    # inputs.self.nixosModules.chromium-overrides
    inputs.self.nixosModules.samba
    inputs.self.nixosModules.docker

    # Or modules from other flakes (such as nixos-hardware):
    inputs.nixos-hardware.nixosModules.common-pc-ssd
    inputs.nixos-hardware.nixosModules.common-cpu-intel
    inputs.nixos-hardware.nixosModules.apple-t2
    inputs.nixos-hardware.nixosModules.common-hidpi

    # You can also split up your configuration and import pieces of it here:
    ../common-configuration.nix

    # Import your generated (nixos-generate-config) hardware configuration
    ./hardware-configuration.nix
  ];

  networking.hostName = "mac-mini-2018";

  programs.ccache.enable = true;

  hardware.firmware = [
    (pkgs.stdenvNoCC.mkDerivation (final: {
      name = "brcm-firmware";
      src = ../firmware/brcm;
      installPhase = ''
        mkdir -p $out/lib/firmware/brcm
        cp ${final.src}/* "$out/lib/firmware/brcm"
      '';
    }))
  ];
}
