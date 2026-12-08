{inputs, ...}: {
    flake-file.inputs.llm-agents.url = "github:numtide/llm-agents.nix";
    flake-follows.exclude = ["llm-agents.nixpkgs" "llm-agents.treefmt-nix"];
    den.aspects.ai.nixos = {
        nixpkgs.overlays = [(_: prev: {llm-agents = inputs.llm-agents.packages.${prev.stdenv.hostPlatform.system};})];
        nix.settings = {
            substituters = ["https://cache.numtide.com"];
            trusted-public-keys = ["niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="];
        };
    };
}
