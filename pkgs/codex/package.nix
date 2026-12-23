{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "codex";
  version = "0.180.0";

  src = fetchurl {
    url = "https://github.com/openai/codex/releases/download/rust-v${finalAttrs.version}/codex-package-aarch64-apple-darwin.tar.gz";
    hash = "sha256:5f97f7d00c22de7823bfd2da5561a0f76c444749b7b0917fd6ffaa33831934b1";
  };

  dontUnpack = true;
  dontConfigure = true;
  dontBuild = true;
  # Preserve upstream signatures and the layout used by daemon update --from-cli.
  dontFixup = true;
  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    tar -xzf "$src" -C "$out"
    runHook postInstall
  '';

  meta = {
    description = "OpenAI Codex CLI with the complete signed macOS package";
    homepage = "https://github.com/openai/codex";
    license = lib.licenses.asl20;
    mainProgram = "codex";
    platforms = [ "aarch64-darwin" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
