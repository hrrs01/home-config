{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  alsa-lib,
  dbus,
  fontconfig,
  freetype,
  libGL,
  libxkbcommon,
  openssl,
  udev,
  vulkan-loader,
  wayland,
  xorg,
  zlib,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "solidcraft";
  version = "0.44.1";

  src = fetchurl {
    url = "https://github.com/tangency-labs/solidcraft/releases/download/v${finalAttrs.version}/solidcraft-${finalAttrs.version}-linux-x86_64.tar.gz";
    hash = "sha256-FkCXdD9v8Rwe65CkMTlkcolV4pdokFIFPk5djSCmQik=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    alsa-lib
    dbus
    fontconfig
    freetype
    libxkbcommon
    openssl
    udev
    wayland
    xorg.libX11
    xorg.libxcb
    xorg.libXcursor
    xorg.libXi
    xorg.libXrandr
    zlib
  ];

  appendRunpaths = [
    (lib.makeLibraryPath [
      libGL
      libxkbcommon
      vulkan-loader
      wayland
      xorg.libX11
      xorg.libXcursor
      xorg.libXi
      xorg.libXrandr
    ])
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r bin share $out/

    runHook postInstall
  '';

  meta = {
    description = "Open-source parametric 3D CAD";
    homepage = "https://github.com/tangency-labs/solidcraft";
    license = with lib.licenses; [
      mit
      asl20
    ];
    mainProgram = "solidcraft";
    platforms = [ "x86_64-linux" ];
  };
})
