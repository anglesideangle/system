{ pkgs, ... }: {
  imports = [
    ./fonts.nix
    ./chromium.nix
  ];

  services.displayManager.cosmic-greeter.enable = true;

  services.desktopManager.cosmic.enable = true;
  services.desktopManager.cosmic.xwayland.enable = false;

  services.system76-scheduler.enable = true;

  environment.systemPackages = [
    pkgs.git
    pkgs.jujutsu
    pkgs.fd
    pkgs.ripgrep
    pkgs.bat
    pkgs.jq
    pkgs.delta
    pkgs.bubblewrap

    pkgs.helix
    pkgs.btop

    pkgs.usbutils
    pkgs.lm_sensors
    pkgs.pciutils
    pkgs.sysstat

    pkgs.wl-clipboard
  ];

  programs.fzf = {
    keybindings = true;
    fuzzyCompletion = true;
  };

  programs.direnv.enable = true;

  services.flatpak.enable = true;

  environment.variables = {
    EDITOR = "hx";
  };
}
