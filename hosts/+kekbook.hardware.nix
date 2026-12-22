{ config, lib, pkgs, modulesPath, ... }:

{
  boot = {
    initrd.availableKernelModules = [
      "xhci_pci" "nvme" "usbhid" "usb_storage" "sd_mod"
    ];
    initrd.kernelModules = [ "dm-snapshot" "cryptd" ];
    initrd.custom-acpi = [
      ./SSDT5.dsl
      ./DSDT.dsl
    ];
    initrd.luks.devices."cryptroot".device = "/dev/disk/by-label/luks";
    kernelModules = [ "kvm-intel" ];
  };

  fileSystems = {
    "/" = {
      device = "none";
      fsType = "tmpfs";
      options = [ "size=8G" "mode=755" ];
    };

    "/home" = { 
      device = "none";
      fsType = "tmpfs";
      neededForBoot = true;
      options = [ "size=8G" "mode=755" ];
    };

    "/data" = {
      device = "/dev/disk/by-label/data";
      fsType = "ext4";
      options = [ "x-systemd.device-timeout=infinity" ];
    };

    "/nix" = { 
      device = "/dev/disk/by-label/nix";
      fsType = "xfs";
      options = [ "x-systemd.device-timeout=infinity" ];
    };

    "/boot" = {
      device = "/dev/disk/by-label/EFI";
      fsType = "vfat"; 
      options= ["umask=0077"];
    };

    "/persist" = { 
      device = "/dev/disk/by-label/persist";
      neededForBoot = true;
      fsType = "ext4";
      options = [ "x-systemd.device-timeout=infinity" ];
    };

    "/persist/home" = {
      device = "/dev/disk/by-label/home";
      fsType = "ext4";
      options = [ "x-systemd.device-timeout=infinity" ];
    };

    "/nix/var/nix/builds" = {
      device = "/dev/disk/by-label/build";
      fsType = "ext4";
      options = [ "x-systemd.device-timeout=infinity" ];
    };
  };


  swapDevices = [ 
    { 
      device = "/dev/disk/by-label/swap"; 
      options = [ "x-systemd.device-timeout=infinity" ];
    }
  ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp230s0f1u1.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp229s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
