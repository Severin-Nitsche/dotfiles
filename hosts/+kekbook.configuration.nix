# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./+kekbook.hardware.nix
      ./impermanence.nix
      ./printNscan.nix
      ./bluetooth.nix
      ./localization_de_mac.nix
      ./niri.nix
      ./suspend.nix
    ];

    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      substituters = [
        "https://nix-community.cachix.org"
        "https://cache.soopy.moe"
      ];
      trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.soopy.moe-1:0RZVsQeR+GOh0VQI9rvnHz55nVXkFardDqfm4+afjPo="
      ];
    };

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = with ((import ../overlays) lib); [
    additions
    modifications
  ];

  # Networking (nmtui instead of wpa_cli)
  networking.hostName = "sevs-kekbook-pro";
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Enable gdm as display/login manager
  # services.displayManager.sddm.enable = true;
  # services.displayManager.sddm.wayland.enable = true;
  services.displayManager.gdm.enable = true;

  # Enable sound.
  services.pipewire = {
    enable = true;
  };

  # Define a user account.
  users.mutableUsers = true;

  users.users.root = {
    isSystemUser = true;
    initialPassword = "";
  };

  users.users.severin = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    initialPassword = "";
    createHome = true;
    packages = with pkgs; [
      home-manager
    ];
  };

  # Enable systemd-homed
  # services.homed.enable = true;
  # Something warns about high system uids

  # Packages installed in system profile.
  environment.systemPackages = with pkgs; [
    vim
    git
  ];
  programs.steam.enable = true;
  programs.localsend.enable = true;

  # Do not change
  system.stateVersion = "24.11";

}

