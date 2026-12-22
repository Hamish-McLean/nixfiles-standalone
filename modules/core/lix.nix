{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.custom.modules.core.lix;
in
{
  options.custom.modules.core.lix = {
    enable = mkEnableOption "Enable lix";
  };

  config = mkIf cfg.enable {
    nix.package = pkgs.lixPackageSets.stable.lix;
    #NOTE: This may be better as an overlay
    # see https://lix.systems/add-to-config/
  };
}
