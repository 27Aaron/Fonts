{
  lib,
  stdenvNoCC,
  fetchurl,
}:

let
  version = "0.868";

  light = fetchurl {
    url = "https://github.com/lxgw/yozai-font/releases/download/v${version}/Yozai-Light.ttf";
    hash = "sha256-DvyEMwiBDATsOU2K8n0Ica2jqcxIYKImq96Iobxns70=";
  };

  regular = fetchurl {
    url = "https://github.com/lxgw/yozai-font/releases/download/v${version}/Yozai-Regular.ttf";
    hash = "sha256-JQcZmKD+anL1TCNecUmG0lljPl/2cLGiteJkOH8zFqw=";
  };

  medium = fetchurl {
    url = "https://github.com/lxgw/yozai-font/releases/download/v${version}/Yozai-Medium.ttf";
    hash = "sha256-BfUPJStFGX0NYUikq8PjfHzUz98DyVW1fCXVPZJPg18=";
  };
in
stdenvNoCC.mkDerivation {
  pname = "yozai-font";
  inherit version;

  # The version updater follows this URL. The other cuts use the same tag.
  src = regular;
  dontUnpack = true;

  # Same order as the `hash` lines above.
  passthru.updateUrls = [
    light.url
    regular.url
    medium.url
  ];

  installPhase = ''
    install -Dm644 ${light} "$out/share/fonts/truetype/Yozai-Light.ttf"
    install -Dm644 "$src" "$out/share/fonts/truetype/Yozai-Regular.ttf"
    install -Dm644 ${medium} "$out/share/fonts/truetype/Yozai-Medium.ttf"
  '';

  meta = {
    description = "Yozai (悠哉字体), a Chinese handwriting font derived from Y.OzFont";
    homepage = "https://github.com/lxgw/yozai-font";
    license = lib.licenses.ofl;
    platforms = lib.platforms.all;
  };
}
