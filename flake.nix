{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  outputs =
    inputs:
    let
      system = "x86_64-linux";
      pkgs = inputs.nixpkgs.legacyPackages.${system};
      inherit (pkgs.writers) writePython3Bin;
    in
    {
      packages.${system}.waybar-peek = writePython3Bin "waybar_peek" { } ./waybar_peek.py;

      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.python3Packages.flake8 ];
      };
    };
}
