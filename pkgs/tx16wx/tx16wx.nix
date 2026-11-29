{
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  makeWrapper,
  #
  libxcb,
  libxcb-util,
  xcbutilxrm,
  libgcc,
  libxcb-cursor,
  libxkbcommon,
  pango,
  cairo,
  harfbuzz,
  fontconfig,
  freetype,
  liburing,
  libsecret,
  glib,
  libuuid,
}:

stdenv.mkDerivation {
  name = "tx16wx";

  src = fetchurl {
    url = "https://www.tx16wx.com/download/tx16wx-software-sampler-3-linux-x64-debian-2/?wpdmdl=19516";
    hash = "sha256-A8jEIunbW+hcqvnslhKt0WEInG9dO7lsffGm3Z2eLVM=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    makeWrapper
  ];

  buildInputs = [
    libxcb
    libxcb-util
    xcbutilxrm
    libgcc
    libxcb-cursor
    libxkbcommon
    pango
    cairo
    harfbuzz
    fontconfig
    freetype
    liburing
    libsecret
    glib
    libuuid
  ];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x "$src" unpack
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib
    cp -r unpack/usr/lib/{vst,vst3,clap} $out/lib
    cp -r unpack/usr/share $out
  '';
}
