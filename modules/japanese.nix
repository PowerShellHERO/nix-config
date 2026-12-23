{ pkgs, ... }: {
  i18n.defaultLocale = "ja_JP.UTF-8";
  time.timeZone = "Asia/Tokyo";

  fonts.packages = with pkgs; [
    cascadia-code
    literata
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji
    (pkgs.callPackage ../packages/klee-one {})
    (pkgs.callPackage ../packages/my-fonts {})
  ];

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-mozc ];
  };
}
