{...}: {
  services.openssh = {
    enable = true;

    settings = {
      PasswordAuthentication = false; # solo llaves
      PermitRootLogin = "no";
      X11Forwarding = false;
      AllowTcpForwarding = "yes"; # pon "yes" si lo necesitas
      AllowUsers = [ "miguelagg"];
    };
    
    openFirewall = false; # mantenlo cerrado salvo que lo uses
  };
}
