# modules/sway.nix
{ pkgs, ... }:
{
  programs.sway = {
    enable = true;
    extraPackages = with pkgs; [
      foot fuzzel swaylock swayidle grim slurp mako
    ];

    # NVIDIA の公式ドライバを使う場合に必要
    extraOptions = [ "--unsupported-gpu" ];
  };
}
