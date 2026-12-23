---
date: 2026-12-05 13:45:37
---

## 完成図イメージ

```
├── flake.nix
├── flake.lock
├── hosts/
│   └── NixOS/
│       ├── default.nix
│       ├── hardware-configuration.nix
│       └── disko.nix
├── modules/        # 再利用可能なシステム設定
└── home/           # Home Manager 設定

├── fonts           # ttf 等を入れとく
```


## 構築コマンド

	mkdir -p ~/nix-config && cd ~/nix-config
	git init
	
	cp /etc/nixos/configuration.nix configuration.nix
	cp ~/.config/home-manager/home.nix home.nix


