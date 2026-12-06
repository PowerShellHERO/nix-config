{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";   # 既存ファイルとの衝突時の保険
    users.quiet = import ../home;
  };
}
