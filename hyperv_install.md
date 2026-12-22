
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

