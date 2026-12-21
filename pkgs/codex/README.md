# Codex

[Codex](https://github.com/openai/codex) is OpenAI’s terminal coding agent.
This package preserves OpenAI’s signatures and includes the helpers and
manifest needed by the shared daemon on Apple Silicon.

```sh
nix run github:zariel/nix-packages#codex
```

With the [flake input](../../README.md#flake-input) and Home Manager:

```nix
programs.codex = {
  enable = true;
  package = inputs.zariel-packages.packages.aarch64-darwin.codex;
};
```

If you use a shared daemon, finish active work before updating it.
Run these commands after installing or upgrading the CLI:

```sh
codex app-server daemon update --from-cli
codex app-server daemon version
```

The daemon stays pinned to the selected package until you update it again.
