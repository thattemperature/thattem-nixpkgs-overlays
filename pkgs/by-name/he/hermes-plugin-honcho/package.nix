{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation rec {

  pname = "hermes-plugin-honcho";
  version = "3.8.0";

  src = fetchFromGitHub {
    owner = "plastic-labs";
    repo = "honcho";
    rev = "v${version}";
    hash = "sha256-CKpj7sXCgiZMRg4d3df15xUOrONQ8AmxNhevMI2NYFI=";
  };

  strictDeps = true;
  __structuredAttrs = true;

  sourceRoot = "source/hermes-plugin-honcho";

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r . "$out"/

    runHook postInstall
  '';

  meta = with lib; {
    description = "Honcho AI-native memory provider plugin for Hermes Agent";
    homepage = "https://github.com/plastic-labs/honcho";
    license = licenses.mit;
  };

}
