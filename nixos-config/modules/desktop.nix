# Wayland compositors, display manager and fonts.
{ pkgs, inputs, ... }:
{
  programs.hyprland.enable = true;
  # programs.hyprland = {
  #   enable = true;
  #   # set the flake package
  #   package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
  #   # make sure to also set the portal package, so that they are in sync
  #   portalPackage =
  #     inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
  # };

  programs.niri = {
    enable = true;
    # niri from the wip flake input, shared by both machines
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri;
  };

  services.displayManager.ly = {
    enable = true;
    settings = {
      # matrix | none | gameoflife
      animation = "none";
      # The character used to mask the password
      asterisk = "*";
      # Erase password input on failure
      clear_password = true;
      # Remove main box borders
      hide_borders = true;
      # Main box margins
      margin_box_h = 2;
      margin_box_v = 1;
      # Input boxes length
      input_len = 34;
    };
  };

  fonts.packages = with pkgs; [
    comfortaa
    jetbrains-mono
    nerd-fonts.noto
    noto-fonts
  ];
}
