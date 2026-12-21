# Proton-CachyOS

[Proton-CachyOS](https://github.com/CachyOS/proton-cachyos) runs Windows
games through Steam on x86-64 Linux.

With the [flake input](../../README.md#flake-input), add the standard build to NixOS:

```nix
imports = [ inputs.zariel-packages.nixosModules.proton-cachyos ];
programs.steam.enable = true;
```

To choose a build directly, omit the module and set:

```nix
programs.steam = {
  enable = true;
  extraCompatPackages = [
    inputs.zariel-packages.packages.x86_64-linux.proton-cachyos
  ];
};
```

On CPUs that support x86-64-v3, substitute `proton-cachyos-x86_64-v3` for
`proton-cachyos` to use the optimized build. Rebuild NixOS, restart Steam
and select the tool under the game's **Properties → Compatibility**.

To migrate from [proton-cachy.nix](https://github.com/zariel/proton-cachy.nix),
change the input URL to `github:zariel/nix-packages`. The default Linux package
and NixOS module still select the standard build.
