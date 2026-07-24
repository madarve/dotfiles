{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      packages.${system}.default = pkgs.buildEnv {
        name = "devtools";
        paths = [
          pkgs.emacs
          pkgs.gopls
          pkgs.pyright
          pkgs.terraform-ls
          pkgs.tflint
          pkgs.terragrunt
        ];
      };
    };
}
