# home/gui.nix
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ghostty
    firefox
    google-chrome
  ];
}
