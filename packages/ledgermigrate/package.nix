{
  lib,
  flake,
  fetchPypi,
  python3Packages,
  stdenv,
}:

python3Packages.buildPythonApplication rec {
  pname = "ledgermigrate";
  version = "0.1.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-7BxocGfKBdNxf2sVdqbQ3oMCBwjm6BKuzruHdYpSBq0=";
  };

  nativeBuildInputs = [
    python3Packages.setuptools
    python3Packages."setuptools-scm"
    python3Packages.wheel
  ];

  propagatedBuildInputs = [
    flake.packages.${stdenv.hostPlatform.system}.ledgercore
    python3Packages.typer
    python3Packages.click
    python3Packages.pyyaml
    python3Packages.packaging
    python3Packages.tomlkit
    python3Packages.filelock
  ];

  pythonImportsCheck = [ "ledgermigrate" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/ledgermigrate --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "Standalone migration engine and historical benchmark lab for Ledgerwerk tools";
    homepage = "https://github.com/ledgerwerk/ledgermigrate";
    changelog = "https://github.com/ledgerwerk/ledgermigrate/releases/tag/v${version}";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "ledgermigrate";
    platforms = platforms.unix;
  };
}
