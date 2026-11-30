{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation {
  pname = "obel-mono";
  # The download URL is not a GitHub release, so the daily updater leaves it.
  version = "1.004";

  src = fetchurl {
    url = "https://typographic.systems/download/ObelMono-1.004.zip";
    hash = "sha256-oULPEe00aoQQDcWqD+txTnqM2ePya29SSAJcCpHoleE=";
  };

  nativeBuildInputs = [ unzip ];

  sourceRoot = "ObelMono-1.004";

  # Static cuts only. The zip also has a variable font, OTF, and WOFF2 of
  # the same faces, and installing those too would register each family twice.
  installPhase = ''
    find ObelMono/ttf/static ObelMonoMasked/ttf/static -name '*.ttf' -exec install -Dm644 -t "$out/share/fonts/truetype" {} +
    install -Dm644 OFL.txt "$out/share/licenses/obel-mono/OFL.txt"
  '';

  meta = {
    description = "Obel Mono, a monospace for terminals and code";
    homepage = "https://typographic.systems/obel-mono";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
