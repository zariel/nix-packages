{
  lib,
  stdenvNoCC,
  fetchurl,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "codex";
  version = "0.179.0";

  src = fetchurl {
    url = "https://github.com/openai/codex/releases/download/rust-v${finalAttrs.version}/codex-package-aarch64-apple-darwin.tar.gz";
    hash = "sha256:f5ddaf7d46079c0129c96a7f338aaa45720dc01ff0c27354c211e7beeecc9333";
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
