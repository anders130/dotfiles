{den, ...}: {
    den.aspects.dev = {
        includes = with den.aspects; [
            ai.agents.claude
            ai.agents.gemini
            android
            direnv
            git
            project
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
