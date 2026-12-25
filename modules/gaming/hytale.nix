{den, ...}: {
    flake-file.inputs.hytale-launcher.url = "github:anders130/hytale-launcher-nix";
    den.aspects.hytale = {
        includes = [den.aspects.game-overlay];
        homeManager = {inputs', ...}: let
            launcher = inputs'.hytale-launcher.packages.default;
        in {
            home.packages = [launcher];
            # its game inherits the launcher's environment
            my.desktop.gameOverlay.packages = [launcher];
        };
    };
}
