{ config, pkgs, ... }:

{
  networking.hostName = "b360m";

  environment.variables = {
    SWAY_UNSUPPORTED_GPU = "true";
  };

  # GPU drivers and settings
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  hardware.nvidia = {
    branch = "legacy_580";
    open = false;
    modesetting.enable = true;
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      gutenprint
      hplip
    ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
