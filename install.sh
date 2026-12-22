#!/usr/bin/env bash
# 使い方(ライブ環境で root になってから):
#   sudo -i
#   ./install.sh desktop Predator
#   # Predator に Install する場合。

#   sudo -i
#   ls /dev/disk/by-id # ディスクを絞れる文字列 <disk>
#   ./install.sh hyperv <disk>

set -euo pipefail

host="${1:?使い方: $0 <host> <by-idの絞り込み文字列>}"
pattern="${2:?使い方: $0 <host> <by-idの絞り込み文字列>}"
repo="$(cd "$(dirname "$0")" && pwd)"
disko_file="$repo/hosts/$host/disko.nix"
nix_opts=(--extra-experimental-features "nix-command flakes")

[ "$(id -u)" -eq 0 ] || { echo "root で実行してください (sudo -i)"; exit 1; }
[ -f "$disko_file" ] || { echo "$disko_file がありません"; exit 1; }

# 1. 対象ディスクを by-id から探す(パーティションは除外、実体で重複を除く)
shopt -s nullglob
declare -A found
for p in /dev/disk/by-id/*"$pattern"*; do
  [[ "$p" == *-part* ]] && continue
  real="$(readlink -f "$p")"
  found[$real]="${found[$real]:-$p}"
done
[ "${#found[@]}" -eq 1 ] || {
  echo "候補が ${#found[@]} 個です。絞り込み文字列を見直してください:"
  ls -l /dev/disk/by-id/ | grep -i -- "$pattern" || true
  exit 1
}
for k in "${!found[@]}"; do dev="$k"; byid="${found[$k]}"; done

# 2. 空であることを確認(再実行時だけ FORCE=1 で省略)
if [ "${FORCE:-0}" != 1 ] && [ -n "$(wipefs -n "$dev")" ]; then
  echo "$dev には既にデータ(パーティションや署名)があります。中止します。"
  wipefs -n "$dev"; exit 1
fi

# 3. 人間による最終確認
echo "=== 全ディスク ==="; lsblk -o NAME,SIZE,MODEL,SERIAL,FSTYPE,MOUNTPOINTS
echo; echo "=== 消去対象 ==="; echo "$byid -> $dev"; lsblk -o NAME,SIZE,MODEL "$dev"
read -r -p "上のディスクを全消去します。続けるなら ERASE と入力: " ans
[ "$ans" = ERASE ] || { echo "中止しました"; exit 1; }

# 4. disko.nix の device を書き換え(device 行が1つのときだけ)
[ "$(grep -c 'device = "' "$disko_file")" -eq 1 ] || { echo "device 行が1つではありません"; exit 1; }
sed -i -E "s|(device = \")[^\"]*(\")|\1${byid}\2|" "$disko_file"
git -C "$repo" add -A

# 5. パーティション作成 → マウント(DISKO_FLAGS に --yes-wipe-all-disks 等を渡せる)
# shellcheck disable=SC2086
nix "${nix_opts[@]}" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount ${DISKO_FLAGS:-} --flake "$repo#$host"

# 6. ハードウェア設定の生成 → インストール
nixos-generate-config --no-filesystems --root /mnt --show-hardware-config \
  > "$repo/hosts/$host/hardware-configuration.nix"
git -C "$repo" add -A
nixos-install --flake "$repo#$host"

# 7. ユーザーのパスワード設定 → 設定のコピー(再起動すると消えるので、ここで保存)
nixos-enter --root /mnt -c 'passwd quiet'
[ -d /mnt/home/quiet ] || { echo "警告: /mnt/home/quiet がありません。手動でコピーしてください"; exit 1; }
cp -a "$repo" /mnt/home/quiet/nix-config
nixos-enter --root /mnt -c 'chown -R quiet:users /home/quiet/nix-config'
ls -la /mnt/home/quiet/nix-config | head -20
echo "完了。再起動後に ~/nix-config を git push してください。"

