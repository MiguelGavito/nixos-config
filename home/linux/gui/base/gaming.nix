{
  pkgs,
  pkgsUnstable,
  ...
}: {
  home.packages = with pkgs; [
    bottles
    pkgsUnstable.heroic
    lutris
    hytale-launcher
    # deadlock-mod-manager
    ankama-launcher
  ];
}
