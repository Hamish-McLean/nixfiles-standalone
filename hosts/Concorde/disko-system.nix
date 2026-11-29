# Disko file for 500 GB M.2 - system
{
  inputs,
  ...
}:
{
  imports = [ inputs.disko.nixosModules.disko ];

  disko.devices.disk.system = {
    device = "/dev/disk/by-id/ata-Samsung_SSD_850_EVO_500GB_S21JNSAG188796L"; # "/dev/nvme0n1";
    type = "disk";
    content = {
      type = "gpt";
      partitions.ESP = {
        size = "2G";
        type = "EF00";
        content = {
          type = "filesystem";
          format = "vfat";
          mountpoint = "/boot";
        };
      };
      partitions.swap = {
        size = "11G";
        content = {
          type = "swap";
          discardPolicy = "both";
        };
      };
      partitions.root = {
        size = "100%";
        content = {
          type = "btrfs";
          subvolumes = {
            "root" = {
              mountpoint = "/";
              mountOptions = [
                "compress=zstd"
                "noatime"
              ];
            };
            "nix" = {
              mountpoint = "/nix";
              mountOptions = [
                "compress=zstd"
                "noatime"
              ];
            };
            "home" = {
              mountpoint = "/home";
              mountOptions = [
                "compress=zstd"
                "noatime"
              ];
            };
          };
        };
      };
    };
  };
}
