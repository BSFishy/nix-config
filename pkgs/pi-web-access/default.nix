{
  buildNpmPackage,
  fetchFromGitHub,
  lib,
}:

let
  version = "0.48.0";
  src = fetchFromGitHub {
    owner = "nicobailon";
    repo = "pi-web-access";
    rev = "4427fb2044adcd176ced091dc82ff787f3b039ff";
    hash = "sha256-g92Z6HdeKAfk9z06OcVCFILmUSN4N0S7UudSvlX6aBY=";
  };
in
buildNpmPackage {
  pname = "pi-web-access";
  inherit version src;

  npmDepsHash = "sha256-kmyoh7lvHssAhSBU2qKqk9ElGgm6Z5BZUtBjy1+hri4=";
  dontNpmBuild = true;

  installPhase = ''
    mkdir -p "$out"
    cp -r . "$out/"
  '';

  meta = {
    description = "Web search and content extraction extension for Pi";
    homepage = "https://github.com/nicobailon/pi-web-access";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
  };
}
