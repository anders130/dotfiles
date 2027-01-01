{den, ...}: {
    den.aspects.work = {
        includes = with den.aspects; [
            zen-work
            claude
            git
            teams
        ];
        nixos.my.teams.browser = "zen-work";
        homeManager = {
            programs.claude-setup.accounts.work = {
                dir = ".claude-work";
                browser = ["zen-work"];
            };
            my.git.extraConfig = ''
                [includeIf "gitdir:~/Projects/Work/"]
                    path = ~/Projects/Work/.gitconfig
            '';
        };
    };
}
