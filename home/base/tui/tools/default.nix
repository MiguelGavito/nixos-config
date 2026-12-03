{ pkgs, ... }: {
  home.packages = with pkgs; [
    # Core CLI utilities
    wget
    ripgrep
    yq-go
    file
    tree
    jq
    fastfetch

    # Extras
    aria2
  ];

  programs.skim = {
    enable = true;
    enableZshIntegration = true;
    defaultCommand = "rg --files --hidden";
    changeDirWidgetOptions = [
      "--preview 'exa --icons --git --color always -T -L 3 {} | head -200'"
      "--exact"
    ];
  };
}
