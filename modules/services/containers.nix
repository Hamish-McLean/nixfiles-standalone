{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.modules.services.containers;
in
{
  options.custom.modules.services.containers = {
    enable = mkEnableOption "Enable containers";
    externalInterface = mkOption {
      example = "eth0";
      description = "Host network interface for container NAT";
      type = lib.types.str;
    };
  };

  config = mkIf cfg.enable {
    boot.kernelModules = [ "tun" ];
    networking.nat = {
      enable = true;
      externalInterface = cfg.externalInterface;
      internalInterfaces = [ "ve-*" ]; # NOTE: consider adding an option for this
    };
  };
}
