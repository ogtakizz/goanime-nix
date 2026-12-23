{ lib, stdenvNoCC, fetchurl, buildFHSEnv }:

let
  version = "2.0.7";

  goanime-bin = stdenvNoCC.mkDerivation {
    pname = "goanime-bin";
    inherit version;

    src = fetchurl {
      url = "https://github.com/alvarorichard/GoAnime/releases/download/v${version}/goanime-linux-amd64.tar.gz";
      sha256 = "92069515ca0520abf08bd446c4d1bc34985e8519cacde9f79d699715c8c6c7c0";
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
