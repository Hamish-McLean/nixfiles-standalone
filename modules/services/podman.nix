{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.modules.services.podman;
in
{
  options.custom.modules.services.podman = {
    enable = mkEnableOption "Enable podman";
  };

  config = mkIf cfg.enable {
    virtualisation.podman = {
      enable = true;
      autoPrune.enable = true;
    };
  };
}
