{den, ...}: {
    den.aspects.dev = {
        includes = with den.aspects; [
            claude
            android
            direnv
            git
            project
        ];
        homeManager.programs.claude-setup.accounts.private.dir = ".claude-personal";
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
