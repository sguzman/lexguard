{
  description = "Lexguard reproducible legal research environment";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/release-26.11";
  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      rust = pkgs.rustPackages_1_99;
    in {
      devShells.${system}.default = assert rust.rustc.version == "1.99.1"; assert pkgs.lean4.version == "4.35.0"; pkgs.mkShell {
        packages = [ rust.rustc rust.cargo rust.rustfmt rust.clippy pkgs.lean4 pkgs.git pkgs.curl pkgs.jq pkgs.coreutils pkgs.libxml2 pkgs.sqlite pkgs.nix-output-monitor ];
      };
    };
}
