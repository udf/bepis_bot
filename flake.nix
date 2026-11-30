{
  description = "bepis_bot Python package";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          python = pkgs.python3;
        in
        {
          default = python.pkgs.callPackage ./packages/bepis-bot.nix { };
        }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          pythonPkg = (
            pkgs.python3.withPackages (ps: [
              ps.telethon
              (pkgs.python3.pkgs.callPackage ./packages/bepis-bot.nix { })
            ])
          );
        in
        {
          default = pkgs.mkShell {
            packages = [
              pythonPkg
            ];
            shellHook = ''
              export NIX_PYTHON_PATH="${lib.getExe pythonPkg}"
            '';
          };
        }
      );

      lib = {
        bepisBot = ./packages/bepis-bot.nix;
      };
    };
}
