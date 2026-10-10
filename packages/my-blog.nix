{ stdenv, zola, cacert }:

stdenv.mkDerivation {
  pname = "my-blog";
  version = "1.0";

  src = ../site;   # no fetcher: a path in the repository is enough

  nativeBuildInputs = [ zola cacert ];   # zola 0.23 requires certificates, even offline

  installPhase = ''
    zola build -o $out
  '';
}
