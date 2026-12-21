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

## Proton-CachyOS on x86-64 Linux

For the standard build, import `inputs.zariel-packages.nixosModules.proton-cachyos`
and enable Steam. The module adds the compatibility tool to Steam. To select
the optimized build on an x86-64-v3 capable CPU, use this configuration instead.

```nix
programs.steam = {
  enable = true;
  extraCompatPackages = [
    inputs.zariel-packages.packages.x86_64-linux.proton-cachyos-x86_64-v3
  ];
};
```

Restart Steam and select the tool under the game's **Properties → Compatibility**.
The overlay exports `proton-cachyos` and `proton-cachyos-x86_64-v3`.
Renovate updates both variants in one PR. Linux CI builds and checks both
Steam compatibility tool layouts and display names.

Users of [proton-cachy.nix](https://github.com/zariel/proton-cachy.nix)
can change just the input URL to `github:zariel/nix-packages`. The Linux
default package and default NixOS module still select the standard build.
