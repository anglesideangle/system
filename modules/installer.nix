{
  nixosSystem,
}:
{
  modulesPath,
  pkgs,
  ...
}:
let
  toplevel = nixosSystem.config.system.build.toplevel;
  diskoScript = nixosSystem.config.system.build.diskoScript;
in
{
  imports = [
    "${modulesPath}/installer/cd-dvd/installation-cd-base.nix"
  ];

  isoImage.storeContents = [
    toplevel
    diskoScript
  ];

  environment.systemPackages = [
    (pkgs.writeShellScriptBin "install-system" ''
      set -euo pipefail

      echo "This will erase the disks defined in the disko config!!!!!!"
      read -rp "Type 'yes' to continue: " ans
      [ "$ans" = yes ] || exit 1

      ${diskoScript}
      nixos-install --no-channel-copy --no-root-passwd --system ${toplevel}
    '')
  ];
}
