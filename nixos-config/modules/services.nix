# System services and session behaviour shared by all machines.
{ pkgs, ... }:
{
  # Firewall is disabled on both machines.
  networking.firewall.enable = false;

  # cloudflare warp cli
  systemd.services.warp-svc = {
    description = "Cloudflare WARP service";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.cloudflare-warp}/bin/warp-svc";
      Restart = "always";
    };
  };

  # lid switch and power key behavior (harmless on the desktop)
  services.logind = {
    settings = {
      Login = {
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
        HandleLidSwitchDocked = "ignore";
        HandlePowerKey = "ignore";
        HandlePowerKeyLongPress = "poweroff";
        HandleSuspendKey = "ignore";
        HandleSuspendKeyLongPress = "hibernate";
      };
    };
  };
}
