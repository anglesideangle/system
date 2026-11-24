{
  imports = [ ../../modules/boot.nix ];

  _boot.luksDevice = "/dev/disk/by-label/luks";
  _boot.attended = true;

  boot.initrd.luks.devices."cryptroot" = {
    device = "/dev/disk/by-label/luks";
    crypttabExtraOpts = [
      "tpm2-device=auto"
      "tpm2-measure-pcr=yes"
    ];
  };

  fileSystems."/" = {
    device = "/dev/vg0/root";
    fsType = "btrfs";
    options = [
      "subvol=@"
      "compress=zstd"
    ];
  };

  fileSystems."/home" = {
    device = "/dev/vg0/root";
    fsType = "btrfs";
    options = [
      "subvol=@home"
      "compress=zstd"
    ];
  };

  # fileSystems."/nix" = {
  #   device = "/dev/vg0/root";
  #   fsType = "btrfs";
  #   neededForBoot = true;
  #   options = [
  #     "subvol=@nix"
  #     "compress=zstd"
  #     "noatime"
  #     "nodev"
  #   ];
  # };

  fileSystems."/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "vfat";
    options = [
      "umask=0077"
      "nosuid"
      "nodev"
      "noexec"
    ];
  };

  swapDevices = [
    {
      device = "/dev/disk/by-uuid/f41eb0b6-65b6-4c65-97c3-d40a04032aa1";
      # randomEncryption.enable = true;
    }
  ];

  /*
    disko.devices = {
      disk = {
        main = {
          device = "/dev/disk/by-id/nvme-WD_BLACK_SN770_500GB_233112800115";
          type = "disk";
          content = {
            type = "gpt";
            partitions = {
              ESP = {
                type = "EF00";
                size = "1G";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [
                    "umask=0077"
                    "nosuid"
                    "nodev"
                    "noexec"
                  ];
                };
              };
              luks = {
                size = "100%";
                content = {
                  type = "luks";
                  name = "cryptroot";
                  settings = {
                    crypttabExtraOpts = [
                      "tpm2-device=auto"
                      "tpm2-measure-pcr=yes"
                    ];
                  };
                  content = {
                    type = "btrfs";
                    extraArgs = [ "-f" ];
                    subvolumes = {
                      "/root" = {
                        mountpoint = "/";
                        mountOptions = [
                          "nosuid"
                          "noexec"
                          "nodev"
                          "compress=zstd"
                        ];
                      };
                      "/nix" = {
                        mountpoint = "/nix";
                        mountOptions = [
                          "nosuid"
                          "nodev"
                          "noatime"
                          "compress=zstd"
                        ];
                      };
                      "/swap" = {
                        mountpoint = "/.swapvol";
                        swap.swapfile.size = "20M";
                      };
                    };
                  };
                };
              };
            };
          };
        };
      };
    };
  */
}
