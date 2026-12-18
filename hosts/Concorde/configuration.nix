# Concorde
_: {
  custom.profiles = {
    core.enable = true;
    server.enable = true;
  };

  custom.modules = {
    network.wakeOnLan.enable = true;
    services = {
      audiobookshelf.enable = true;
      containers = {
        enable = true;
        externalInterface = "eno1";
      };
    };
  };

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = "Concorde";

  services.openssh.enable = true;

  system.stateVersion = "26.05";
}
