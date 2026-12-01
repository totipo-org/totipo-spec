{
  description = "Optional jailed Codex for Totipo specification development";

  inputs = {
    project.url = "path:../..";
    nixpkgs.follows = "project/nixpkgs";
    llm-agents.url = "github:numtide/llm-agents.nix";
    jailed-agents = {
      url = "github:andersonjoseph/jailed-agents";
      inputs.llm-agents.follows = "llm-agents";
    };
  };

  outputs = { nixpkgs, project, jailed-agents, ... }: {
    packages = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        projectTools = project.devShells.${system}.default.buildInputs;
        jailedCodex = jailed-agents.lib.${system}.makeJailedCodex {
          extraPkgs = projectTools ++ [ pkgs.stdenv.cc ];
          fwdEnv = [ "GOPATH" "GOBIN" ];
        };
      in {
        default = jailedCodex;
        jailed-codex = jailedCodex;
      });
  };

  nixConfig = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [ "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" ];
  };
}
