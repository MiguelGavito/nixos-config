{
  pkgsUnstable,
  config,
  pkgs,
  ...
}: {
  #networking.hostName = "elnavio"; # defined on configuration
  #networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager = {
    enable = true;

    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };

  services.tailscale.enable = true;

  networking.firewall.trustedInterfaces = [ "tailscale0"];
  
  environment.systemPackages = with pkgs; [
    # conexion a labahia
    pkgsUnstable.tailscale
    
    # nordvpn 
    wireguard-tools
    networkmanager
    openvpn
    networkmanager-openvpn

  ];

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;
}
