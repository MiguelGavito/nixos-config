
{ ... }:

let
  # Available modes: "server" or "normal"
  powerMode = "server";

  lidAction =
    if powerMode == "server"
    then "ignore"
    else "hibernate";

in
{
  # Lid behavior
  services.logind = {
    lidSwitch = lidAction;
    lidSwitchExternalPower = lidAction;
    lidSwitchDocked = lidAction;
  };

  # Keep power management targets available
  systemd.targets.sleep.enable = true;
  systemd.targets.suspend.enable = true;
  systemd.targets.hibernate.enable = true;
  systemd.targets.hybrid-sleep.enable = true;
}
