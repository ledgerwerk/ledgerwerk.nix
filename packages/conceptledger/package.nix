{
  lib,
  flake,
  fetchPypi,
  python3Packages,
  stdenv,
}:

python3Packages.buildPythonApplication rec {
  pname = "conceptledger";
  version = "0.1.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-X8o3+sDMmOVYNNEeIW+piyWWeD7wcD4Zq0aKQeAUiNc=";
  };

  nativeBuildInputs = [
    python3Packages.setuptools
    python3Packages."setuptools-scm"
    python3Packages.wheel
  ];

  propagatedBuildInputs = [
    flake.packages.${stdenv.hostPlatform.system}.ledgercore
    python3Packages.typer
    python3Packages.rich
    python3Packages.tomlkit
  ];

  pythonImportsCheck = [ "conceptledger" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/conceptledger --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "Source-aware concept refinement ledger for coding-agent workflows";
    homepage = "https://github.com/ledgerwerk/conceptledger";
    changelog = "https://github.com/ledgerwerk/conceptledger/releases/tag/v${version}";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "conceptledger";
    platforms = platforms.unix;
  };
}
