{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.profiles.desktop;
in
{
  imports = [ ../modules ];

  options.custom.profiles.desktop = {
    enable = mkEnableOption "Enable desktop profile";
  };

  config = mkIf cfg.enable {
    custom.modules.desktop = mkDefault {
      luciole.enable = true;
      niri.enable = false;
      noctalia-greeter.enable = true;
      umbriel.enable = true;
    };

    custom.modules.hardware = mkDefault {
      audio.enable = true;
      bluetooth.enable = true;
      ddc.enable = true;
      printing.enable = true;
    };

    custom.modules.network = mkDefault {
      # libredns.enable = true;
      opensnitch.enable = false;
      stevenblack.enable = false;
    };

    boot.plymouth.enable = mkDefault true;

    programs = {
      firefox.enable = mkDefault true;
      kdeconnect.enable = mkDefault true;
      # ladybird.enable = mkDefault true;
      localsend.enable = mkDefault true;
    };

    services.flatpak.enable = mkDefault false;

    virtualisation.waydroid.enable = true;
  };
}
