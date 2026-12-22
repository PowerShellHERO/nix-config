{ config, ... }:
{
    nixpkgs.config.allowUnfree = true;
    services.xserver.videoDrivers = [ "nvidia" ];
        hardware.graphics.enable = true;

    hardware.nvidia = {
        modesetting.enable = true;
        # RTX 40 系はオープンカーネルモジュールが使える
        open = true;
        nvidiaSettings = true;
        package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
}
