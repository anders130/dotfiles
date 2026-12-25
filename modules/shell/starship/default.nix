{den, ...}: {
    den.aspects.starship = {
        includes = [den.aspects.live-theming];
        nixos = {
            environment.sessionVariables.STARSHIP_CONFIG = "$HOME/.config/starship.toml";
        };
        homeManager = {
            config,
            lib,
            ...
        }: {
            stylix.targets.starship.enable = false;
            my.desktop.liveTheming.apps = ["starship"];
            programs.starship = {
                enable = true;
                enableFishIntegration = config.programs.fish.enable;
                settings = lib.importTOML ./starship.toml;
            };
        };
    };
}
