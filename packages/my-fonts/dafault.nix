{ stdenvNoCC }:

## nix-config/fonts に入ってる font 全部インストール
## 確認 fc-list | grep <font>

stdenvNoCC.mkDerivation {
  pname = "my-fonts";
  version = "1.0";

  src = ../../fonts;

  installPhase = ''
    mkdir -p $out/share/fonts

    find $src -type f \
      \( -iname '*.ttf' \
      -o -iname '*.otf' \
      -o -iname '*.ttc' \) \
      -exec install -m644 {} $out/share/fonts/ \;
  '';
}
