{ lib, pkgs, ... }:

{
  # 明示的に group を作成
  users.groups.keyd = {};

  users.users.quiet = {
    isNormalUser = true;
    extraGroups = [
        "wheel"
        "networkmanager"
        "keyd"
    ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

  environment.systemPackages = with pkgs; [
    git
    vim
    keyd
  ];

  programs.nix-ld.enable = true;   # 動的リンクのバイナリを動かす保険

  nix.settings.experimental-features = lib.mkDefault [ "nix-command" "flakes" ];
}
