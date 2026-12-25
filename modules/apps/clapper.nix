{den, ...}: {
    den.aspects.clapper = {
        includes = [den.aspects.window-rules];
        homeManager = {pkgs, ...}: {
            home.packages = [pkgs.clapper];
            my.desktop.windowRules.clapper = {
                match = "com.github.rafostar.Clapper";
                opacity = "opaque";
            };
        };
    };
}
