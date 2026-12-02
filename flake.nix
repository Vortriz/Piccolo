{
  description = "A delightful color picker and selector for Linux";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems =
        f:
        nixpkgs.lib.genAttrs systems (
          system:
          f {
            inherit system;
            pkgs = nixpkgs.legacyPackages.${system};
          }
        );
    in
    {
      packages = forAllSystems (
        { system, pkgs }:
        let
          piccolo = pkgs.callPackage ./package.nix { };
        in
        {
          inherit piccolo;
          default = piccolo;
        }
      );

      devShells = forAllSystems (
        { system, pkgs }:
        {
          default = pkgs.mkShell {
            inputsFrom = [ self.packages.${system}.piccolo ];

            packages = with pkgs; [
              clippy
              rust-analyzer
              rustfmt
            ];
          };
        }
      );
    };
}
