{ config, pkgs, lib, ... }:

{
  services.keyd = {
    enable = true;

    keyboards.default = {
      ids = [ "*" ];

      settings.main = {
        n = "j";
        j = "n";
        t = "f";
        f = "t";
      };

      settings.control = {
        space = "S-space";
        # d = "S-backspace";
      };
    };
  };

  systemd.services.keyd.serviceConfig = {
    CapabilityBoundingSet = lib.mkForce [
      "CAP_IPC_LOCK"
      "CAP_SYS_NICE"
      "CAP_SETGID"
    ];

    RestrictSUIDSGID = lib.mkForce false;
  };
}
# 手動
# set r rate 200 34


