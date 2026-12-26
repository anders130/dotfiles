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
                # TODO: remove once devenv's nix fork builds against libgit2 2.x
                (devenv.override {
                    nixVersions =
                        nixVersions
                        // {nixComponents_git = nixVersions.nixComponents_git.overrideScope (_: _: {inherit libgit2;});};
                })
            ];
            services.tailscale.enable = true;
        };
    };
}
