{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
}:

let
  version = "2.14.0.7";
in
stdenv.mkDerivation {
  name = "sws";

  src = fetchurl {
    url = "https://sws-extension.org/download/featured/sws-${version}-Linux-x86_64.tar.xz";
    hash = "sha256-N95A548TzQBKJncNjx1iKG8us6YIPigYHCjdHGvmQdM=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ autoPatchelfHook ];

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/UserPlugins/reaper_sws-x86_64.so
    runHook postInstall
  '';
}
