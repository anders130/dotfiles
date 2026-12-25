{den, ...}: {
    den.aspects.yazi = {
        includes = [den.aspects.hidden-apps];
        homeManager = {config, ...}: {
            my.desktop.hiddenApps = ["yazi"];
            programs.yazi = {
                enable = true;
                enableFishIntegration = config.programs.fish.enable;
                shellWrapperName = "y";
                settings.opener.play = [
                    {
                        run = "xdg-open \"$@\"";
                        orphan = true;
                    }
                ];
            };
        };
    };
}
