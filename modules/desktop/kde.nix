
{
  config,
  lib,
  pkgs,
  ...
}: {
  options.desktops.kde.enable = lib.mkEnableOption "KDE Plasma 6";

  config = lib.mkIf config.desktops.kde.enable {
    services.xserver.enable = true;
    services.desktopManager.plasma6.enable = true;

    xdg.portal.enable = true;

    # Keep GNOME Keyring for now, as in the existing setup.
    services.gnome.gnome-keyring.enable = true;

    programs.ssh.askPassword = 
      lib.mkForce "${pkgs.kdePackages.ksshaskpass}/bin/ksshaskpass";

    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      kwallet
      kwalletmanager
    ];
  };
}
