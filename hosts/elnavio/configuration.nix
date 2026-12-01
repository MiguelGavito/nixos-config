# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{pkgs, ...}: {
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/default.nix
  ];

  networking.hostName = "elnavio";
  # time.timeZone = "America/Monterrey";
  time.timeZone = "Europe/Stockholm";
  i18n.defaultLocale = "en_US.UTF-8";

  nixpkgs.config.allowUnfree = true;

  # What shell is used systemwide
  programs.zsh.enable = true;

  # Permitir ejecutar binarios Linux externos (Android Emulator, etc.)
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      glib
      libGL
      libx11
      libxext
      libxrender
      libxi
      libxcb
      libxkbcommon
      fontconfig
      freetype
      alsa-lib
      libpulseaudio
      libpng
      nspr
      nss
      dbus
    ];
  };

  # Desktop selection is now handled in outputs/x86_64-linux/src/elnavio.nix
  # This allows both GNOME and Niri to be installed and selectable at GDM login

  # cursor para cada escritorio
  desktops.gnome.cursorTheme = "Adwaita";

  # configuration for a asus tuf a15
  # is on the imports

  # MOVER LA CONFIGURACION DEN UN IMPORT O MODULO SEPARADO, QUIZAS QUE SEA EN EL USUARIO

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent ={
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
