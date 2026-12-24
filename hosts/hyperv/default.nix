{ ... }:

{
  imports = [
      ../../modules/common.nix
      ./disko.nix
      ./hardware-configuration.nix
      ../../modules/ssh-on-demand.nix
      ../../modules/xfce.nix
      ../../modules/japanese.nix
      ../../modules/keyboard.nix
  ];

  networking.hostName = "hyperv";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.initrd.availableKernelModules = [ "hv_vmbus" "hv_storvsc" ];

  # 仮置き。VM 上で nixos-generate-config を実行したら、
  # 生成された hardware-configuration.nix を import してここは消す
  # fileSystems."/" = { device = "/dev/disk/by-label/nixos"; fsType = "ext4"; };

  virtualisation.hypervGuest.enable = true;   # オプション名は NixOS Options Search で確認

  # 試験用。ログイン用の仮パスワード
  # users.users.quiet.initialPassword = "changeme";

  home-manager.users.quiet.imports = [ ../../home/gui.nix ];

  nixpkgs.config.allowUnfree = true;   # google-chrome が unfree のため

  system.stateVersion = "26.11";   # 仮置き。実際のインストール時に生成される値で置き換える
}
