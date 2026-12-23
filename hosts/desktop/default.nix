{ ... }:

# パスワードは，インストール後，再起動前に
# sudo nixos-enter --root /mnt -c 'passwd quiet'

{
    imports = [
        ../../modules/common.nix
        ./disko.nix
        ./hardware-configuration.nix
        ../../modules/desktop.nix
        ../../modules/japanese.nix
        ../../modules/keyboard.nix
        ../../modules/user.nix
    ];

    networking.hostName = "desktop";
    networking.networkmanager.enable = true;
    users.users.quiet.extraGroups = [ "networkmanager" ];

    boot.loader.systemd-boot.enable = true;
    boot.loader.systemd-boot.configurationLimit = 20;
    boot.loader.efi.canTouchEfiVariables = true;

    # Wi-Fi などのファームウェア
    hardware.enableRedistributableFirmware = true;
    # Windows と時刻を合わせる
    time.hardwareClockInLocalTime = true;

    # ライブ環境の `nixos-version` の major.minor に合わせる
    system.stateVersion = "26.11";
}
