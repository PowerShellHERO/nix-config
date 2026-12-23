{ config, pkgs, ... }:

{
  services.keyd = {
    enable = true;
  };

  # services.keyd = {
  #   enable = true;

  #   keyboards.default = {
  #     ids = [ "*" ];

  #     settings.main = {
  #       n = "j";
  #       j = "n";
  #       t = "f";
  #       f = "t";
  #     };
  #   };
  # };

  # x11
  # set r rate 200 50 (50 はかなり早い。
  # vim で `e` 押しっぱとかだと見えない)
  # もっと低くていいとは思う
  # services.xserver = {
  #   enable = true;
  #   autoRepeatDelay = 200;
  #   autoRepeatInterval = 50;
  # };
  # wayland ではコンポジターが keyrepeat を管理する
  # xfce でもそうかも……。
}

