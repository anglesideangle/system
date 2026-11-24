{
  lib,
  pkgs,
  ...
}:
{
  system.tools.nixos-generate-config.enable = false;
  system.tools.nixos-install.enable = false;
  system.tools.nixos-enter.enable = false;
  system.tools.nixos-rebuild.enableRun0Elevation = true;

  environment.defaultPackages = lib.mkForce [
    pkgs.rsync
    pkgs.strace
    pkgs.util-linux
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
      "ca-derivations"
      "auto-allocate-uids"
    ];
    trusted-users = [ "root" ];
    allowed-users = [ "@wheel" ];
    auto-optimise-store = true;
    # pure-eval = true;
  };

  nix.gc = {
    automatic = true;
    dates = "monthly";
  };

  nix.channel.enable = false;

  documentation.man = {
    enable = true;
    man-db.enable = false;
    mandoc.enable = true;
  };

  # latest (lts) kernel?
  boot.kernelPackages = pkgs.linuxPackages_latest;

  programs.nh = {
    enable = true;
    flake = "/home/asa/system";
  };

  programs.ssh.extraConfig = ''
    SetEnv TERM=xterm-256color
    SetEnv COLORTERM=truecolor
  '';

  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
      dockerSocket.enable = true;
    };
  };
}
