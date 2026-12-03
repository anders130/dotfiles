{dots, ...}: {
    flake-file.inputs.hytale-launcher.url = "github:anders130/hytale-launcher-nix";
    dots.gaming.provides.hytale = {
        includes = [dots.desktop.provides.game-overlay];
        homeManager = {inputs', ...}: let
            launcher = inputs'.hytale-launcher.packages.default;
        in {
            home.packages = [launcher];
            # its game inherits the launcher's environment
            my.desktop.gameOverlay.packages = [launcher];
        };
    };
}
