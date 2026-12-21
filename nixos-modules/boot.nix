{ config, pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelParams = [ "nomodeset" ];
  boot.loader.timeout = 0;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  
  networking.hostName = "nixos-lamp";
  
  # Completely remove NetworkManager
  networking.networkmanager.enable = false;

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";
}
