{ stdenv, zola, cacert, src }:

stdenv.mkDerivation {
  pname = "my-blog";
  version = "1.0";

  inherit src;

  nativeBuildInputs = [ zola cacert ];   # zola 0.23 requires certificates, even offline

  installPhase = ''
    zola build -o $out
  '';
}
