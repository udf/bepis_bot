{
  lib,
  buildPythonPackage,
  setuptools,
  telethon,
}:

buildPythonPackage {
  pname = "bepis-bot";
  version = "0.0.1";
  pyproject = true;

  src = ../.;

  build-system = [ setuptools ];
  propagatedBuildInputs = [ telethon ];

  doCheck = false;

  meta = {
    description = "A plugin-based bot framework";
    license = lib.licenses.agpl3Only;
  };
}
