
## Hyper-V

   [Disko](./install.sh) 実験用

　空の仮想ディスクを追加

*   仮想マシンをシャットダウン
*   設定 -> SCSIコントローラー (or IDE コントローラー)
	-> ハードドライブ -> 追加 -> 新規 -> 空の仮想ディスク VHDX
	*   ディスク容量可変
	*   ディスク構成: 新しい空の仮想ハードディスクを作成 -> サイズ入力


## 実験

    sudo -i
    ls /dev/disk/by-id # ディスクを絞れる文字列 <disk>
    ./install.sh hyperv <disk>

## 確認事項

*   ディスクをひとつに絞り込めない場合は停止する
*   install.sh 遂行語は git checkout
	*   hosts/hyperv/disko.nix
	*   hardware-configuration.nix
	*   が書き換わっているので戻す

## 方法

● （仮想）ライブ環境

```sh
sudo -i
# 一時パスワードを設定。ライブ環境でのみ有効
passwd root
# IP アドレスを確認
hostname -I
# 鯖確認
systemctl status sshd
```


● ssh で接続

```sh
# 独自の root 用 minimal config
curl -fsSL https://raw.githubusercontent.com/PowerShellHERO/dotfiles/main/minimal.sh | bash
nix-shell -p git
git clone https://github.com/PowerShellHERO/nix-config/ /root/nix-config
cd nix-config
```


● disk のチェック

　仮想ディスクだと id で見分けがつかない。仮想ドライブを増設している場合は
サイズで区別する。この場合 `sda`

```sh
lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS
#NAME   SIZE TYPE FSTYPE   MOUNTPOINTS
#loop0  1.5G loop squashfs /nix/.ro-store
#sda    127G disk
#sdb      1G disk
#sr0    1.6G rom  iso9660  /iso
```

● 空であることを確認 (空だと何も出力されない -n は dryrun)

```sh
wipefs -n /dev/sdb /dev/sdb

# 対象のディスクを確認
ls -l /dev/disk/by-id/
# total 0
# scsi-14d534654202020207305e3437703544694957d7ced624a7d -> ../../sr0
# scsi-3600224801a30edc3095ebb6bb209ac5c -> ../../sda
# scsi-360022480e91f79abd33f64d2735664f7 -> ../../sdb
# wwn-0x600224801a30edc3095ebb6bb209ac5c -> ../../sda
# wwn-0x60022480e91f79abd33f64d2735664f7 -> ../../sdb
```

　
　今回欲しかった情報。

　scsi-3600224801a30edc3095ebb6bb209ac5c -> ../../sda

	bash install.sh hyperv scsi-3600224801a30edc3095ebb6bb209ac5c


## fonts の テスト

　ssh 外から

```sh
scp -r C:\Users\quiet\Desktop\nix-config\fonts quiet@<ip>:/home/quiet/nix-config/fonts
```


## chezmoi のテスト

*   chezmoi の ~/.config/chezmoi のコピーが必要
*   chmod 600 ~/.config/chezmoi/key.txt

```sh
pkill fcitx5
chezmoi init --apply https://github.com/PowerShellHERO/dotfiles.git
```

## mozc のテスト

　chezmoi 後，反映には reboot が必要。

　fcitx5 本体の設定もまだなので，手動で。（IME切り替えの keymap のみ）

