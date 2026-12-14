{
  description = "Home Assistant custom component: GitHub Copilot Usage";

  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      forAllSystems = nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # pkgs.home-assistant-custom-components.github_copilot_usage
      overlays.default = final: prev: {
        home-assistant-custom-components = prev.home-assistant-custom-components // {
          github_copilot_usage = final.callPackage ./nix/package.nix { };
        };
      };

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          github_copilot_usage = pkgs.callPackage ./nix/package.nix { };
          default = self.packages.${system}.github_copilot_usage;
        }
      );

      formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.nixfmt);
    };
}
