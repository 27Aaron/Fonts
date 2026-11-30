{
  lib,
  stdenvNoCC,
  fetchurl,
}:

let
  version = "3.126";

  regular = fetchurl {
    url = "https://github.com/lxgw/kose-font/releases/download/v${version}/Xiaolai-Regular.ttf";
    hash = "sha256-4vaNrw5yd3qM9YvIPeG5hjSyUeU33b/KJLCuUNGALaI=";
  };

  mono = fetchurl {
    url = "https://github.com/lxgw/kose-font/releases/download/v${version}/XiaolaiMono-Regular.ttf";
    hash = "sha256-gCtljbSS4Crltln1tW19Tvj3dglRW9zIL0Yq6RKIjDM=";
  };
in
stdenvNoCC.mkDerivation {
  pname = "kose-font";
  inherit version;

  # The version updater follows this URL. The mono cut uses the same tag.
  src = regular;
  dontUnpack = true;

  # Same order as the `hash` lines above, so the hash updater can refresh both.
  passthru.updateUrls = [
    regular.url
    mono.url
  ];

  installPhase = ''
    install -Dm644 "$src" "$out/share/fonts/truetype/Xiaolai-Regular.ttf"
    install -Dm644 ${mono} "$out/share/fonts/truetype/XiaolaiMono-Regular.ttf"
  '';

  meta = {
    description = "Xiaolai (小赖字体), a Chinese handwriting font derived from Seto Font";
    homepage = "https://github.com/lxgw/kose-font";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
