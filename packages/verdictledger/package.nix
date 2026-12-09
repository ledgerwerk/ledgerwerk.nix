{
  lib,
  flake,
  fetchPypi,
  python3Packages,
  stdenv,
}:

python3Packages.buildPythonApplication rec {
  pname = "verdictledger";
  version = "0.1.0";
  pyproject = true;

  src = fetchPypi {
    inherit pname version;
    hash = "sha256-UJRF22I/P2KpYfKwjpkVB/IPyvcaLSz2rwDM2/fWj+o=";
  };

  postPatch = ''
    substituteInPlace pyproject.toml --replace-fail 'hatchling>=1.27,<1.28' 'hatchling'
  '';

  nativeBuildInputs = [
    python3Packages.hatchling
    python3Packages.hatch-vcs
  ];

  propagatedBuildInputs = [
    flake.packages.${stdenv.hostPlatform.system}.ledgercore
  ];

  pythonImportsCheck = [ "verdictledger" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/verdictledger --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "File-backed, agent-oriented code review ledger";
    homepage = "https://github.com/ledgerwerk/verdictledger";
    changelog = "https://github.com/ledgerwerk/verdictledger/releases/tag/v${version}";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "verdictledger";
    platforms = platforms.unix;
  };
}
