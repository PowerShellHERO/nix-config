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

# { config, pkgs, lib, ... }:
# 
# {
#   services.keyd.enable = true;
# 
#   systemd.services.keyd.serviceConfig = {
#     CapabilityBoundingSet = lib.mkForce [
#       "CAP_IPC_LOCK"
#       "CAP_SYS_NICE"
#       "CAP_SETGID"
#     ];
# 
#     RestrictSUIDSGID = false;
#   };
# 
#   services.keyd = {
# 
#     keyboards.default = {
#       ids = [ "*" ];
# 
#        settings.main = {
#            n = "j";
#            j = "n";
#        #    t = "f";
#        #    f = "t";
#        };
#     };
#   };
# 
# 
# 
#   # settings.keyd.keyboards.default = {
#   #   ids = [ "*" ];
# 
#   #    settings.main = {
#   #        n = "j";
#   #        j = "n";
#   #    #    t = "f";
#   #    #    f = "t";
#   #    };
#   # };
# 
#   # x11
#   # set r rate 200 50 (50 はかなり早い。
#   # vim で `e` 押しっぱとかだと見えない)
#   # もっと低くていいとは思う
#   # services.xserver = {
#   #   enable = true;
#   #   autoRepeatDelay = 200;
#   #   autoRepeatInterval = 50;
#   # };
#   # wayland ではコンポジターが keyrepeat を管理する
#   # xfce でもそうかも……。
# }

