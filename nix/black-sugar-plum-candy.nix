{
  lib,
  stdenvNoCC,
  fetchurl,
}:

stdenvNoCC.mkDerivation {
  pname = "black-sugar-plum-candy";
  # Name-table version. The file lives in the repository, not a release.
  version = "1.000";

  src = fetchurl {
    url = "https://github.com/lxgw/BlackSugarPlumCandy/raw/b1623f8438e3587d7cc01f4ca5c83d317e27239a/TTF/BlackSugarPlumCandy-Bold.ttf";
    hash = "sha256-G7ixbtM1xdzoV8I1Otqpvezk5SKiyJUgAaJSTsF99nY=";
  };

  dontUnpack = true;

  installPhase = ''
    install -Dm644 "$src" "$out/share/fonts/truetype/BlackSugarPlumCandy-Bold.ttf"
  '';

  meta = {
    description = "Black Sugar Plum Candy (黑糖话梅), a rounded cute-style font";
    homepage = "https://github.com/lxgw/BlackSugarPlumCandy";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
