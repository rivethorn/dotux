{ config, lib, pkgs, ... }:

{
  # hardware-configuration.nix
  # This is a placeholder — NixOS generates this automatically during install.
  # Copy your actual /etc/nixos/hardware-configuration.nix here after installation.
  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "btrfs";
  };

  fileSystems."/boot/efi" = {
    device = "/dev/disk/by-label/efi";
    fsType = "vfat";
  };

  swapDevices = [ ];
}