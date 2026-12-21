{
  runCommand,
  jq,
  codex,
}:
runCommand "codex-package-check" { nativeBuildInputs = [ jq ]; } ''
  cd ${codex}
  jq -e --arg version '${codex.version}' '
    .version == $version and .target == "aarch64-apple-darwin" and
    .entrypoint == "bin/codex" and .execServer == "bin/codex-exec-server" and
    .pathDir == "codex-path" and .resourcesDir == "codex-resources"
  ' codex-package.json
  for exe in bin/codex bin/codex-exec-server bin/codex-code-mode-host codex-path/rg; do
    test -x "$exe"
  done
  test -d codex-resources
  export HOME="$TMPDIR"
  test "$(bin/codex --version)" = "codex-cli ${codex.version}"
  touch "$out"
''
