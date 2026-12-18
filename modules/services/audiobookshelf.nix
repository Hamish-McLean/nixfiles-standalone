{
  config,
  lib,
  ...
}:
with lib;
let
  cfg = config.custom.modules.services.audiobookshelf;
in
{
  options.custom.modules.services.audiobookshelf = {
    enable = mkEnableOption "Enable audiobookshelf";
  };

  config = mkIf cfg.enable {
    containers.audiobookshelf = {
      autoStart = true;
      privateNetwork = true;
      hostAddress = "192.168.100.1";
      localAddress = "192.168.100.2";

      # Required for tailscale funnel in the container
      allowedDevices = [
        {
          node = "/dev/net/tun";
          modifier = "rwm";
        }
      ];

      bindMounts = {
        "/var/lib/audiobookshelf" = {
          hostPath = "/mnt/seagate/audiobookshelf";
          isReadOnly = false;
        };
        "/audiobooks" = {
          hostPath = "/mnt/seagate/audiobookshelf/audiobooks";
          isReadOnly = false;
        };
        "/podcasts" = {
          hostPath = "/mnt/seagate/audiobookshelf/podcasts";
          isReadOnly = false;
        };
      };

      config = _: {
        system.stateVersion = "26.05";

        networking = {
          firewall.enable = true;
          useHostResolvConf = false;
        };
        services.resolved.enable = true;

        services.tailscale.enable = true;

        services.audiobookshelf = {
          enable = true;
          dataDir = "audiobookshelf";
          host = "0.0.0.0"; # "127.0.0.1";
          port = 8000;
        };

        systemd.services.audiobookshelf.environment = {
          METADATA_PATH = "/var/lib/audiobookshelf/metadata";
          BACKUP_PATH = "/var/lib/audiobookshelf/metadata/backups";
        };
      };
    };
  };
}
