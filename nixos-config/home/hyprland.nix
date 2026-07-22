{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;
  hyprspace = inputs.Hyprspace.packages.${system}.Hyprspace;
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    # set the flake package
    package = inputs.hyprland.packages.${system}.hyprland;
    portalPackage = inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland;

    # Load Hyprspace via Hyprland's NATIVE `plugin` config keyword — not HM's
    # `plugins = [...]` option. HM's option emits `exec-once=hyprctl plugin load`,
    # which runs AFTER the config is parsed, so a parse-time `bind` to a plugin
    # dispatcher (overview:toggle) fails with "Invalid dispatcher does not exist".
    #
    # The native `plugin = <path>` keyword instead loads the plugin during config
    # processing; Hyprland then clears the transient error and auto-reloads, so
    # binds to the plugin's dispatchers register cleanly. This also survives
    # `hyprctl reload`. The path is interpolated from the flake so it tracks
    # plugin rebuilds. Add more plugins with additional `plugin = ...` lines.
    extraConfig = ''
      plugin = ${hyprspace}/lib/libHyprspace.so
    ''
    + builtins.readFile ./hyprland.conf;
  };
}
