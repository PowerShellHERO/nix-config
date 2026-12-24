
## 前提

	git add -A
	nix build .#nixosConfigurations.desktop.config.system.build.toplevel --dry-run

　Install 前に Build を評価できるか確認

*   ventoy に ISO と memo

## やること

*   dry-run の確認
*   ./hosts/desktop/default.nix
	*   stateVersion を ISO に合わせる

## preInstall

```sh
# 独自の root 用 minimal config
curl -fsSL https://raw.githubusercontent.com/PowerShellHERO/dotfiles/main/minimal.sh | bash
nix-shell -p git
git clone https://github.com/PowerShellHERO/nix-config/ /root/nix-config
cd nix-config
```

```sh
# USB のパーティションを探す。 例
lsblk -f
sudo mkdir -p /mnt/ventoy
# sudo mount <dev/path> /mnt/ventoy
sudo mount /dev/sdb1 /mnt/ventoy
```

## Install

	sudo -i

	git clone https://github.com/PowerShellHERO/nix-config

	lsblk -o NAME,SIZE,MODEL,SERIAL
	ls -l /dev/disk/by-id/


　disko を実行する前に `--dry-run` で内容を確認する:

　他のディスクの名前が出力されないこと。

	# disko (--mode destroy,format,mount)
	nixos-generate-config --no-filesystems --root /mnt --show-hardware-config > hosts/desktop/hardware-configuration.nix
	git add -A
	nixos-install --flake .#desktop

	bash install.sh desktop <id>
	bash install.sh desktop Predator


　再起動前

	git push
	nixos-enter # password 設定

　再起動 -> BIOS or (F11) -> Linux Boot Manager

	reboot

