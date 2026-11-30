{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation rec {
  pname = "helix-mono";
  version = "1.0";

  src = fetchurl {
    url = "https://github.com/HelixDB/helix-mono/releases/download/v${version}/HelixMono-${version}.zip";
    hash = "sha256-8WOxELHZ/Yf89f7Wn9IEkbi0YXC//ZPU4dsN9VSP24A=";
  };

  nativeBuildInputs = [ unzip ];

  sourceRoot = "HelixMono";

  installPhase = ''
    find ttf -name '*.ttf' -exec install -Dm644 -t "$out/share/fonts/truetype" {} +
    install -Dm644 OFL.txt "$out/share/licenses/helix-mono/OFL.txt"
  '';

  meta = {
    description = "Helix Mono, a monospace derived from JetBrains Mono";
    homepage = "https://github.com/HelixDB/helix-mono";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
