# nix-packages

Nix packages maintained by [zariel](https://github.com/zariel). Each package
has an explicit platform list. The flake exports named packages and an overlay.

## Codex on Apple Silicon

```sh
nix run github:zariel/nix-packages#codex -- --version
```

The package preserves the signed OpenAI CLI, helper binaries, manifest and
resources from the complete release archive. To update a separately managed
daemon, first finish active work, then run these commands from the new CLI.

```sh
codex app-server daemon update --from-cli
codex app-server daemon version
```

This pins the daemon to that package. Repeat after upgrading the CLI.
The flake never restarts a running daemon during a build or activation.

## Flake input

```nix
inputs.zariel-packages = {
  url = "github:zariel/nix-packages";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

Use `inputs.zariel-packages.packages.${system}.codex` directly or add
`inputs.zariel-packages.overlays.default` to your Nixpkgs overlays.
The overlay replaces `pkgs.codex` on Apple Silicon.

## Development

Run `nix flake check` on the target platform. On macOS, also run
`nix build .#codex` and `bash pkgs/codex/check-darwin.sh result` to verify
the signing identity and test daemon installation in a temporary home.

Renovate tracks the stable release asset and its SHA-256 together, refreshes
the lock weekly and automerges PRs after required CI passes. The packaging
code is Apache-2.0 licensed. Upstream artifacts retain their own licenses.
