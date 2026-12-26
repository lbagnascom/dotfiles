{ config, pkgs, inputs, ... }:

{
  networking.hostName = "thinkpad";

  imports = [
    inputs.nixos-hardware.nixosModules.lenovo-thinkpad-t480
  ];

  environment.variables = {
    WLR_RENDER_NO_EXPLICIT_SYNC = 1;
  };

  services.fwupd.enable = true;

  boot.initrd.luks.devices."luks-557b969c-c75d-40b9-826b-f115902bed73".device = "/dev/disk/by-uuid/557b969c-c75d-40b9-826b-f115902bed73";

  boot.initrd.luks.devices."luks-557b969c-c75d-40b9-826b-f115902bed73".allowDiscards = true;
  boot.initrd.luks.devices."luks-9f83734b-ef64-4640-97c8-8bc329036305".allowDiscards = true;

  services.upower.enable = true;

  nix.extraOptions = ''
    !include /etc/nixos/github-token
  '';
}
