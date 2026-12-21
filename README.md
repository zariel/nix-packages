# nix-packages

| Package | Platform | Description |
| --- | --- | --- |
| [Codex](pkgs/codex/) | `aarch64-darwin` | OpenAI’s signed coding agent CLI |
| [Proton-CachyOS](pkgs/proton-cachyos/) | `x86_64-linux` | Steam compatibility tool with standard and x86-64-v3 builds |

## Flake input

```nix
inputs.zariel-packages = {
  url = "github:zariel/nix-packages";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

Use `inputs.zariel-packages.packages.${system}` for individual packages or
add `inputs.zariel-packages.overlays.default` to `nixpkgs.overlays`.
