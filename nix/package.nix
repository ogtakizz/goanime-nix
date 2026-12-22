{ lib, stdenvNoCC, fetchurl, buildFHSEnv }:

let
  version = "2.0.6";

  goanime-bin = stdenvNoCC.mkDerivation {
    pname = "goanime-bin";
    inherit version;

    src = fetchurl {
      url = "https://github.com/alvarorichard/GoAnime/releases/download/v${version}/goanime-linux-amd64.tar.gz";
      sha256 = "fda9dcc92befd0e4765fcd8c797b34d131b8eb5208e188b8b0e9970d1713b4a5";
    };

    sourceRoot = ".";
    dontFixup = true;

    installPhase = ''
      install -Dm755 goanime-linux-amd64 $out/bin/goanime
    '';
  };
in
buildFHSEnv {
  pname = "goanime";
  inherit version;

  targetPkgs = pkgs: with pkgs; [
    mpv
    yt-dlp
    ffmpeg
    cacert
    stdenv.cc.cc.lib 
  ];

  runScript = "${goanime-bin}/bin/goanime";

  meta = {
    mainProgram = "goanime";
    platforms = [ "x86_64-linux" ];
    license = lib.licenses.mit;
  };
}
