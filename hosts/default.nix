{
  nixpkgs,
  hardware,
  lanzaboote,
  disko,
}:
let
  inherit (nixpkgs) lib;

  mkInstaller = import ../modules/installer.nix;

  fw13 = lib.nixosSystem {
    modules = [
      ./fw13
      hardware.nixosModules.framework-13-7040-amd
      lanzaboote.nixosModules.lanzaboote
      disko.nixosModules.disko
    ];
  };
  fw13-installer = lib.nixosSystem {
    system = "x86_64-linux";
    modules = [
      (mkInstaller { nixosSystem = fw13; })
    ];
  };
in
{
  inherit fw13 fw13-installer;
}
