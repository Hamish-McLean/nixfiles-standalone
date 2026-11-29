# Concorde
_: {
  custom.profiles = {
    core.enable = true;
    server.enable = true;
  };

  custom.modules = {
    network.wakeOnLan.enable = true;
  };

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  networking.hostName = "Concorde";

  services.openssh.enable = true;

  system.stateVersion = "26.05";
}
