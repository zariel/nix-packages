{
  description = "Nix packages maintained by zariel";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "aarch64-darwin"
        "x86_64-linux"
      ];
      packagesFor =
        pkgs:
        let
          system = pkgs.stdenv.hostPlatform.system;
        in
        nixpkgs.lib.optionalAttrs (system == "aarch64-darwin") {
          codex = pkgs.callPackage ./pkgs/codex/package.nix { };
        }
        // nixpkgs.lib.optionalAttrs (system == "x86_64-linux") {
          proton-cachyos = pkgs.callPackage ./pkgs/proton-cachyos/package.nix { };
          proton-cachyos-x86_64-v3 = pkgs.callPackage ./pkgs/proton-cachyos/package.nix {
            variant = "x86_64_v3";
            steamDisplayName = "Proton-CachyOS (x86-64-v3)";
          };
        };
    in
    {
      overlays.default = final: _: packagesFor final;
      packages = forAllSystems (
        system:
        let
          packages = packagesFor nixpkgs.legacyPackages.${system};
        in
        packages
        // nixpkgs.lib.optionalAttrs (system == "x86_64-linux") { default = packages.proton-cachyos; }
      );
      nixosModules.proton-cachyos = { pkgs, ... }: {
        programs.steam.extraCompatPackages = [
          self.packages.${pkgs.stdenv.hostPlatform.system}.proton-cachyos
        ];
      };
      nixosModules.default = self.nixosModules.proton-cachyos;
      checks.aarch64-darwin.codex =
        nixpkgs.legacyPackages.aarch64-darwin.callPackage ./pkgs/codex/tests.nix
          {
            inherit (self.packages.aarch64-darwin) codex;
          };
      checks.x86_64-linux.proton-cachyos =
        nixpkgs.legacyPackages.x86_64-linux.callPackage ./pkgs/proton-cachyos/tests.nix
          {
            inherit (self.packages.x86_64-linux) proton-cachyos proton-cachyos-x86_64-v3;
          };
      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
