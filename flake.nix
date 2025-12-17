{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: let 
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
    azhpkg = pkgs.buildGoModule {
      pname = "azurehound";
      version = "2.8.2-custom-agent";
      src = pkgs.fetchFromGitHub {
        owner = "SpecterOps";
        repo = "AzureHound";
        rev = "f7bf368df61b11c9b007ee138d4bff54ca04ef9a";
        hash = "sha256-dXiGzkWs2q4Mr8JRBUSpxAq0yNVkF7rKHgrx3F2UfDA=";
      };

      vendorHash = "sha256-+iNFWKFNON4HX2mf4O29zAdElEkIGIx55Wi9MRtg1dg=";
    };
  in {
    packages.x86_64-linux.default = azhpkg;
  };
}
