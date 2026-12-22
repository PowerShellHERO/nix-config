{
  description = "NixOS configurations (WSL, Hyper-V) with Home Manager";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nixos-wsl, home-manager, disko, ... }:
    let
      # 全ホスト共通
      commonModules = [
        home-manager.nixosModules.home-manager
        ./modules/home-manager.nix
      ];
    in
    {
      nixosConfigurations.wsl = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          nixos-wsl.nixosModules.default
          ./hosts/wsl
        ] ++ commonModules;
      };

      nixosConfigurations.hyperv = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          disko.nixosModules.disko
          ./hosts/hyperv
        ] ++ commonModules;
      };

      nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          disko.nixosModules.disko
          ./hosts/desktop
        ] ++ commonModules;
      };
    };

    /* Host を増やす時は
      ホスト固有のモジュールを書いて ++ commonModules;
    */
}
