{
  lib,
  flake,
  fetchurl,
  python3Packages,
}:

let
  typesafe-sdk = python3Packages.buildPythonPackage rec {
    pname = "typesafe-sdk";
    version = "0.7.6";
    pyproject = true;

    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/c0/79/a97acbe27941c8d07c69d3e86bc23621bc48f417d40d78d32efc0d61394e/typesafe_sdk-0.7.6.tar.gz";
      hash = "sha256-8tl1e+5G90NcQF7LV2M0SxTa7NUEPxdurCkai1yjNgk=";
    };

    postPatch = ''
      substituteInPlace pyproject.toml \
        --replace-fail '  "License :: OSI Approved :: MIT License",' "" \
        --replace-fail 'requires = ["uv_build>=0.12.5,<0.14"]' 'requires = ["setuptools"]' \
        --replace-fail 'build-backend = "uv_build"' 'build-backend = "setuptools.build_meta"'
    '';

    nativeBuildInputs = [
      python3Packages.setuptools
      python3Packages.wheel
    ];

    propagatedBuildInputs = [
      python3Packages.anyio
      python3Packages.httpx2
      python3Packages.packaging
      python3Packages.pydantic
      python3Packages.pydantic-core
      python3Packages.tenacity
      python3Packages.typing-extensions
      python3Packages.truststore
    ];

    pythonImportsCheck = [ "typesafe_sdk" ];

    meta = with lib; {
      description = "Python SDK for TypeSafe AI API";
      homepage = "https://typesafe.ai";
      license = licenses.mit;
      sourceProvenance = with sourceTypes; [ fromSource ];
      platforms = platforms.unix;
    };
  };
in
python3Packages.buildPythonApplication rec {
  pname = "pyjev";
  version = "0.2.1";
  pyproject = true;

  src = fetchurl {
    url = "https://files.pythonhosted.org/packages/a2/eb/a9ea6f48b23adebc170c7d50294457296a56b4fe49624728fc76ee2aae2f/pyjev-0.2.1.tar.gz";
    hash = "sha256-HTzKJCZIIfHINdVIX5go1QSEX0bU9KkwxjxjA+k7x7E=";
  };

  nativeBuildInputs = [
    python3Packages.setuptools
    python3Packages."setuptools-scm"
    python3Packages.wheel
  ];

  propagatedBuildInputs = [
    typesafe-sdk
    python3Packages.jsonschema
    python3Packages.typer
    python3Packages.keyring
    python3Packages.tomli
  ];

  pythonImportsCheck = [ "pyjev" ];

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    $out/bin/pyjev --help > /dev/null
    runHook postInstallCheck
  '';

  passthru.category = "Utilities";

  meta = with lib; {
    description = "Reusable, confidence-aware Jev decisions for Python and the shell";
    homepage = "https://github.com/ledgerwerk/pyjev";
    changelog = "https://github.com/ledgerwerk/pyjev/releases/tag/v${version}";
    license = licenses.asl20;
    sourceProvenance = with sourceTypes; [ fromSource ];
    mainProgram = "pyjev";
    platforms = platforms.unix;
  };
}
