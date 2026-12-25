{inputs, ...}: {
    flake-file.inputs = {
        claude-setup = {
            url = "path:/home/jesse/Projects/Private/claude-setup";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        antigravity = {
            url = "github:sickn33/antigravity-awesome-skills";
            flake = false;
        };
        spec-kit-extensions = {
            url = "github:RbBtSn0w/spec-kit-extensions";
            flake = false;
        };
    };

    den.aspects.claude = {
        nixos.nixpkgs.overlays = [inputs.claude-setup.overlays.default];
        homeManager = {pkgs, ...}: {
            imports = [inputs.claude-setup.homeModules.default];
            programs.claude-setup = {
                enable = true;
                settings = {
                    includeCoAuthoredBy = false;
                    theme = "auto";
                };
                plugins = with pkgs.claude-plugins; [
                    caveman
                    superpowers
                    (speckit-with-extensions ["${inputs.spec-kit-extensions}/superpowers-bridge"])
                ];
                skills.clean-code = "${inputs.antigravity}/skills/clean-code";
                mcpServers = {inherit (pkgs.claude-mcp) nixos;};
                statusline = ["account" "model" "context" "tokens" "limits" "branch"];
            };
        };
    };
}
