{ pkgs, ... }: {
  imports = [
    ./fonts.nix
    ./apps.nix
  ];

  services.displayManager.cosmic-greeter.enable = true;

  services.desktopManager.cosmic.enable = true;
  services.desktopManager.cosmic.xwayland.enable = false;

  services.system76-scheduler.enable = true;

  environment.systemPackages = [
    pkgs.helix
    pkgs.wl-clipboard
    pkgs.git
    # pkgs.chromium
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
