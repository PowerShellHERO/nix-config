
## 前提

	git add -A
	nix build .#nixosConfigurations.desktop.config.system.build.toplevel --dry-run

　Install 前に Build を評価できるか確認


## やること

*   dry-run の確認
*   ./hosts/desktop/default.nix
	*   stateVersion を ISO に合わせる

## Install

	git clone https://github.com/PowerShellHERO/nix-config

	lsblk -o NAME,SIZE,MODEL,SERIAL
	ls -l /dev/disk/by-id/


　disko を実行する前に `--dry-run` で内容を確認する:

　他のディスクの名前が出力されないこと。

	# disko (--mode destroy,format,mount)
	nixos-generate-config --no-filesystems --root /mnt --show-hardware-config > hosts/desktop/hardware-configuration.nix
	git add -A
	nixos-install --flake .#desktop

　再起動前

	git push
	nixos-enter # password 設定

　再起動 -> BIOS or (F11) -> Linux Boot Manager


