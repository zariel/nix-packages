#!/usr/bin/env bash
set -euo pipefail

package=$(realpath "$1")
for exe in codex codex-code-mode-host codex-exec-server; do
  codesign --verify --strict -R='anchor apple generic and certificate leaf[subject.OU] = "2DC432GLL2"' "$package/bin/$exe"
done

# The updater writes its own package selection. Never use the caller's daemon.
export CODEX_HOME
CODEX_HOME=$(mktemp -d /private/tmp/codex-test.XXXXXXXX)
trap 'rm -rf "$CODEX_HOME"' EXIT
"$package/bin/codex" app-server daemon update --from-cli --yes
installed="$CODEX_HOME/packages/app-server-daemon/current"
cmp "$installed/bin/codex" "$package/bin/codex"
cmp "$installed/codex-package.json" "$package/codex-package.json"
