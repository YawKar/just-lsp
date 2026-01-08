{
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-darwin"
      ];
      perSystem =
        { pkgs, system, ... }:
        {
          _module.args.pkgs = let
            overlays = [ (import inputs.rust-overlay) ];
          in import inputs.nixpkgs {
            inherit system overlays;
          };

          devShells.default = pkgs.mkShell {
            buildInputs = with pkgs; [
              # programming languages
              rust-bin.stable.latest.default
            ];

            shellHook = ''
              echo "Development shell loaded"
            '';
          };
        };
    };
}
