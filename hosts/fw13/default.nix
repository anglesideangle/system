{
  imports = [
    ./partitions.nix
    ../../modules/desktop.nix
    ../../modules/generic.nix
    ../../modules/networking.nix
  ];

  hardware.facter.reportPath = ./facter-report.json;

  hardware.enableAllFirmware = false;
  hardware.enableAllHardware = false;
  hardware.enableRedistributableFirmware = true;

  services.fwupd.enable = true;

  networking.hostName = "fw13";
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  users.users.asa = {
    isNormalUser = true;
    home = "/home/asa";
    uid = 1000;
    hashedPasswordFile = "/var/passwd";
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
      "video"
    ];
  };

  # temp stuff for class
  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="1d50", ATTRS{idProduct}=="608c", MODE="0666"

    SUBSYSTEM=="usb", ATTRS{idVendor}=="0403", GROUP="dialout", MODE="0660"
  ''
  + builtins.readFile ./70-openfpgaloader.rules;

  hardware.framework.enableKmod = false;
  hardware.framework.laptop13.audioEnhancement.enable = true;
  hardware.graphics.enable32Bit = false;

  system.stateVersion = "25.05";
}
