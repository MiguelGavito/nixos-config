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
    pkgsUnstable.deadlock-mod-manager
    pkgsUnstable.ankama-launcher
    prismlauncher
  ];
}
