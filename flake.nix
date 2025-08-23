# Based on swww's flake: https://github.com/LGFae/swww
{
    description = "Dev shells for string-path a Rust library";
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
        rust-overlay = {
            url = "github:oxalica/rust-overlay";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };
    outputs = {
        self,
        nixpkgs,
        rust-overlay,
        ...
    }: let
        inherit (nixpkgs) lib;
        systems = [
            "x86_64-linux"
            "aarch64-linux"
            "x86_64-darwin"
            "aarch64-darwin"
        ];
        pkgsFor = lib.genAttrs systems (system:
            import nixpkgs {
                localSystem.system = system;
                overlays = [(import rust-overlay)];
            });
    in {
        formatter = lib.mapAttrs (_: pkgs: pkgs.alejandra) pkgsFor;
        devShells = lib.mapAttrs (system: pkgs: {
            default = pkgs.mkShell.override {
                stdenv = pkgs.stdenvAdapters.useMoldLinker pkgs.clangStdenv;
            } {
                buildInputs = with pkgs; [
                    (rust-bin.stable.latest.default.override {
                        extensions = [
                            "rust-analyzer"
                            "rust-src"
                        ];
                    })
                ];
            };
        })
        pkgsFor;
    };
}
