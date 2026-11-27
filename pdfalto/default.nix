{ stdenv
, libpng
, zlib
, libxml2
, freetype
, icu
, cmake
, fontconfig
}:
stdenv.mkDerivation {
  pname = "pdfalto";
  version = "0.6.3";

  nativeBuildInputs = [
    cmake
  ];

  buildInputs = [
    libpng
    zlib
    libxml2
    freetype
    fontconfig
    icu
  ];

  src = builtins.fetchGit {
    url = "https://www.github.com/kermitt2/pdfalto.git";
    ref = "master";
    rev = "345ae8eaf27d44f76ec25c705d36dca90af190e3";
    shallow = true;
    submodules = true;
  };

  enableParallelBuilding = true;

  postConfigure = ''
    cp xpdf-*/aconf.h ../xpdf-*/
  '';

  installPhase = ''
    mkdir -p "$out/bin"
    install -m755 pdfalto "$out/bin"
  '';
}
