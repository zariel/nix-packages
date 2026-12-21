{
  description = "Nix packages maintained by zariel";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      overlays.default =
        final: _:
        nixpkgs.lib.optionalAttrs (final.stdenv.hostPlatform.system == system) {
          codex = final.callPackage ./pkgs/codex/package.nix { };
        };
      packages.${system} = self.overlays.default pkgs pkgs;
      checks.${system}.codex = pkgs.callPackage ./pkgs/codex/tests.nix {
        inherit (self.packages.${system}) codex;
      };
      formatter.${system} = pkgs.nixfmt;
    };
}
