{den, ...}: {
    den.aspects.dev = {
        includes = with den.aspects; [
            ai.agents.claude
            ai.agents.gemini
            ai.tools.spec-kit
            android
            direnv
            git
            project
            sops
        ];
        nixos = {pkgs, ...}: {
            my.nvix.type = "full";
            environment.systemPackages = with pkgs; [
                tokei
                nix-melt
                statix
                devenv
            ];
            services.tailscale.enable = true;
        };
    };
}
