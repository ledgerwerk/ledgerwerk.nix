{
  lib,
  flake,
  fetchurl,
  python3Packages,
  stdenv,
}:

python3Packages.buildPythonApplication rec {
  pname = "planledger";
  version = "0.4.1";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/4b/0a/5c19372440e14a213c4682d889f453c409c84cf01cfa83141ae9d5666271/planledger-0.4.1.tar.gz";
    hash = "sha256-bw+cjmcmg+cTIO102xtr92gHarMpTGcsEXsVkbriB80=";
  };

  nativeBuildInputs = [
    python3Packages.pythonRelaxDepsHook
    python3Packages.setuptools
    python3Packages."setuptools-scm"
    python3Packages.wheel
  ];

  pythonRelaxDeps = [ "ledgercore" ];

  propagatedBuildInputs = [
    flake.packages.${stdenv.hostPlatform.system}.ledgercore
    python3Packages.typer
    python3Packages.click
    python3Packages.pyyaml
    python3Packages."jinja2"
    python3Packages."markdown-it-py"
    python3Packages.tomli
  ];

  pythonImportsCheck = [ "planledger" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/planledger --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "Durable project-state storage and CLI for coding workflows";
    homepage = "https://github.com/ledgerwerk/planledger";
    changelog = "https://github.com/ledgerwerk/planledger/releases/tag/v${version}";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "planledger";
    platforms = platforms.unix;
  };
}
