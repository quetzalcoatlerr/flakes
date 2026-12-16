{
  description = "quetzal c project template";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        # systems for which you want to build the `perSystem` attributes
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      perSystem = { pkgs, system, ... }: {
        devShells.${system}.default = pkgs.mkShell {
          nativeBuildInputs = [
            pkgs.clang-tools
            pkgs.gnumake
            pkgs.gcc

            pkgs.valgrind
            pkgs.bear
          ];

          runtimeInputs = [];
        };
      };
    };
}
