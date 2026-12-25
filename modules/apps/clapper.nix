{...}: {
    den.aspects.clapper = {
        homeManager = {pkgs, ...}: {
            home.packages = [pkgs.clapper];
            my.desktop.windowRules.clapper = {
                match = "com.github.rafostar.Clapper";
                opacity = "opaque";
            };
        };
    };
}
