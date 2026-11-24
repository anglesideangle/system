{
  config,
  lib,
  pkgs,
  ...
}:
{
  options._boot = {
    luksDevice = lib.mkOption {
      type = lib.types.path;
      description = "path of the luks device";
    };
    attended = lib.mkOption {
      type = lib.types.bool;
      description = "whether this machine boots attended";
    };
  };

  config =
    let
      cfg = config._boot;
    in
    {
      boot.lanzaboote = {
        enable = true;
        pkiBundle = "/var/lib/sbctl";
        configurationLimit = 4;
        measuredBoot = {
          enable = true;
          pcrs = [
            0
            4
            7
          ];
          autoCryptenroll = {
            enable = true;
            device = cfg.luksDevice;
          };
        };
        autoGenerateKeys.enable = true;
        autoEnrollKeys = {
          enable = true;
          autoReboot = true;
        };
      };

      boot.initrd.systemd.tpm2.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.loader.systemd-boot.enable = lib.mkForce false;

      environment.systemPackages = [
        pkgs.sbctl
        (pkgs.writeShellScriptBin "cryptenroll" ''
          systemd-cryptenroll \
            --tpm2-device=auto \
            ${lib.optionalString cfg.attended "--tpm2-with-pin=true \ "}
            --tpm2-pcrlock=/var/lib/systemd/pcrlock.json \
            ${cfg.luksDevice}
        '')
      ];

      boot.supportedFilesystems = lib.mkForce [
        "btrfs"
        "vfat"
      ];

      system.nixos-init.enable = true;
      users.mutableUsers = false;
      services.userborn.enable = true;
      system.etc.overlay.enable = true;

      boot.tmp.cleanOnBoot = true;
      boot.tmp.useTmpfs = true;
      systemd.services.nix-daemon = {
        environment.TMPDIR = "/var/tmp";
      };

      # disable suid binary wrappers
      security.sudo.enable = false;
      security.polkit.enablePkexecWrapper = false;
      # security.shadow.enable = false;
      security.account-utils.enable = true;
      security.pam.services.login.startSession = true;

      boot.zswap.enable = true;
      services.irqbalance.enable = true;

      services.kmscon.enable = true;

      # security.lockKernelModules = true;
      security.protectKernelImage = true;
    };
}
