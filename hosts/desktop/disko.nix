{
    disko.devices.disk.main = {
        type = "disk";
# ライブ環境で `ls -l /dev/disk/by-id/ | grep -i predator` を実行し
# nvme-Predator_... のパスに置き換える(partN の付いていない方)
# 詳細は install 時に持ち込む script と memo
        device = "/dev/disk/by-id/nvme-Predator_SSD_GM6_1TB_PSAF46160403005";
        content = {
            type = "gpt";
            partitions = {
                ESP = {
                    # 世代が溜まるので VM より大きめ
                    size = "1G";
                        type = "EF00";
                    content = {
                        type = "filesystem";
                        format = "vfat";
                        mountpoint = "/boot";
                        mountOptions = [ "umask=0077" ];
                    };
                };
                root = {
                    size = "100%";
                    content = {
                        type = "filesystem";
                        format = "ext4";
                        mountpoint = "/";
                    };
                };
            };
        };
    };
}

