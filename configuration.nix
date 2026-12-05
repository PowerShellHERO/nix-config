# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{ config, lib, pkgs, ... }:

{
  imports = [
  ];

  # 既存の imports や system.stateVersion はそのまま残す

  wsl.enable = true;
  wsl.defaultUser = "quiet";   # UserName

  users.users.quiet = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };


  programs.zsh.enable = true;
  users.users.quiet.shell = pkgs.zsh;

  environment.systemPackages = with pkgs; [
    git
    vim
    # wl-clipboard
  ];

  programs.nix-ld.enable = true;   # 動的リンクのバイナリを動かす保険 
 
  nix.settings.experimental-features = lib.mkDefault [ "nix-command" "flakes" ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
