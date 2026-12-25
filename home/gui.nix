# home/gui.nix
{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    ghostty
    firefox
    google-chrome
  ];

  # フォント: ~/.local/share/fonts/my-fonts -> ~/nix-config/fonts
  # ~/nix-config/fonts に置いたファイルは git 管理外(.gitignore)。
  # Nix store にコピーせず直接リンクするので，追加しても rebuild 不要。
  # 反映は `fc-cache -f` (起動中のアプリは再起動)。
  # リポジトリを ~/nix-config 以外に移したら，ここも直すこと。

  ## link の確認
  ## > readlink -f ~/.local/share/fonts/my-fonts
  ## /home/quiet/nix-config/fonts
  xdg.dataFile."fonts/my-fonts".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nix-config/fonts";

}
