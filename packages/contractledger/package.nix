{
  lib,
  flake,
  fetchPypi,
  python3Packages,
}:

python3Packages.buildPythonApplication rec {
  pname = "contractledger";
  version = "0.1.2";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-A4Sww/RKU4wzlfIJVCV5SKQ9eGUGTF44Kc9xSNWgG5Y=";
  };

  nativeBuildInputs = [
    python3Packages.setuptools
    python3Packages.setuptools-scm
    python3Packages.wheel
  ];

  pythonImportsCheck = [ "contractledger" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/contractledger --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "Executable Python contracts and verification evidence for coding agents";
    homepage = "https://github.com/ledgerwerk/contractledger";
    changelog = "https://github.com/ledgerwerk/contractledger/blob/v${version}/docs/changelog.md";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "contractledger";
    platforms = platforms.unix;
  };
}
