{
  config,
  inputs,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.modules.desktop.luciole;
in
{
  imports = [ inputs.luciole.nixosModules.default ];

  options.custom.modules.desktop.luciole = {
    enable = mkEnableOption "Enable luciole";
  };

  config = mkIf cfg.enable {
    programs.luciole.enable = true;
    services = {
      avahi.enable = mkDefault true;
      gvfs.enable = mkDefault true;
    };
  };
}
