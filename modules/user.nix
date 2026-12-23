{ config, pkgs, ... }:

{
    users.users.quiet.extraGroups = [
        "wheel"
        "networkmanager"
        "keyd"
    ];
}
