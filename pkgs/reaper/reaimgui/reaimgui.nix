{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  #
  cairo,
  fontconfig,
  freetype,
  glib,
  gtk3,
  libepoxy,
  libpng,
  zlib,
}:

let
  version = "0.10.0.5";
in
stdenv.mkDerivation {
  name = "reaimgui";

  src = fetchurl {
    url = "https://codeberg.org/cfillion/reaimgui/releases/download/v${version}/reaper_imgui-x86_64.so";
    hash = "sha256-uWejCzVvHGiatFfyzjk7k2Jn5Ch5OezmFuENdDmeKZc=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ autoPatchelfHook ];

  buildInputs = [
    cairo
    fontconfig
    freetype
    glib
    gtk3
    libepoxy
    libpng
    zlib
  ];

  installPhase = ''
    runHook preInstall
        install -Dm755 $src $out/UserPlugins/reaper_imgui-x86_64.so
        runHook postInstall
  '';

  meta = {
    description = "Dear ImGui bindings for REAPER's ReaScript API";
    homepage = "https://github.com/cfillion/reaimgui";
    license = lib.licenses.lgpl3Plus;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
