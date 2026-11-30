{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
}:

stdenvNoCC.mkDerivation {
  pname = "harmonyos-sans";
  # The mirror publishes this drop as 1.0.0. The files inside are the
  # 2021-06-02 set, and the repository has no release tags to follow.
  version = "1.0.0";

  src = fetchurl {
    # fetchurl refuses a filename that contains a space.
    name = "harmonyos-sans.zip";
    url = "https://github.com/huawei-fonts/HarmonyOS-Sans/raw/33ab3b81b92c01f5e340c89960872bee174d8704/HarmonyOS%20Sans.zip";
    hash = "sha256-gG5ouMrQaEjWDachFRnHtwqBWIzcGc7A1yOAV6BybT4=";
  };

  nativeBuildInputs = [ unzip ];

  sourceRoot = "HarmonyOS Sans";

  installPhase = ''
    mkdir -p "$out/share/fonts/truetype"
    find . -name '*.ttf' -exec install -Dm644 -t "$out/share/fonts/truetype" {} +
    install -Dm644 HarmonyOS_Sans/LICENSE.txt "$out/share/licenses/harmonyos-sans/LICENSE.txt"
  '';

  meta = {
    description = "HarmonyOS Sans, Huawei's sans-serif typeface";
    homepage = "https://github.com/huawei-fonts/HarmonyOS-Sans";
    license = lib.licenses.unfree;
    platforms = lib.platforms.all;
  };
}
