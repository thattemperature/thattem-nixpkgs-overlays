{
  # Basic
  lib,
  buildPythonPackage,
  fetchPypi,
  # Build system
  setuptools,
  wheel,
  # Dependencies
  httpx,
  pydantic,
}:

buildPythonPackage rec {
  pname = "honcho-ai";
  version = "2.10.0";
  pyproject = true;

  src = fetchPypi {
    pname = "honcho_ai";
    inherit version;
    hash = "sha256-Z1F32UTrsl8MA40uqKxFF7Y9tQ5BIQ3e21wscFrdnxk=";
  };

  build-system = [
    setuptools
    wheel
  ];

  dependencies = [
    httpx
    pydantic
  ];

  pythonImportsCheck = [ "honcho" ];

  meta = with lib; {
    description = "Official Python SDK for Honcho, the AI-native conversational memory platform";
    homepage = "https://github.com/plastic-labs/honcho";
    changelog = "https://github.com/plastic-labs/honcho/blob/main/sdks/python/CHANGELOG.md";
    license = licenses.asl20;
  };
}
