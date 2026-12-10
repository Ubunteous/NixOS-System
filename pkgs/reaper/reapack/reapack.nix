{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  #
  zlib,
  curl,
  libxml2_13,
  glib,
}:

let
  version = "1.2.6"; # use either let or finalAttrs to introduce a variable
in
stdenv.mkDerivation {
  name = "reapack";

  src = fetchurl {
    url = "https://codeberg.org/cfillion/reapack/releases/download/v${version}/reaper_reapack-x86_64.so";
    hash = "sha256-NdgPY9gXTJZK9YnH2HxHKKoY8GiZ3Ohz4z+NVS0bx+A=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [
    zlib
    curl
    libxml2_13
    glib
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/UserPlugins/reaper_reapack-x86_64.so
    runHook postInstall
  '';
}
