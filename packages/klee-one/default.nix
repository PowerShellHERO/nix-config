{ lib, stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation {
  pname = "klee-one";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "fontworks-fonts";
    repo = "Klee";
    rev = "master";
    hash = "sha256-zjiV6IeY/IdoqhrCJEze6sWo1+ZiDHlUNOm+PRhesaU=";
  };

  installPhase = ''
    runHook preInstall

    install -Dm644 \
      fonts/ttf/KleeOne-SemiBold.ttf \
      $out/share/fonts/truetype/KleeOne-SemiBold.ttf

    install -Dm644 \
      OFL.txt \
      $out/share/licenses/klee-one/OFL.txt

    runHook postInstall
  '';

  meta = {
    description = "Klee One SemiBold font";
    homepage = "https://github.com/fontworks-fonts/Klee";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}

