# Bluetooth, graphics, audio and input — common to all machines.
{ pkgs, ... }:
{
  # bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # graphics
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      vpl-gpu-rt # for newer GPUs on NixOS >24.05 or unstable
      mesa
      # onevpl-intel-gpu  # for newer GPUs on NixOS <= 24.05
      # intel-media-sdk   # for older GPUs
    ];
  };

  # sound
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # touchpad / mouse (enabled by default in most desktopManagers)
  services.libinput.enable = true;
}
