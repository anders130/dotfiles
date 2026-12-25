{den, ...}: {
    den.aspects.spectra = {
        includes = [den.aspects.game-overlay];
        # the file programs.spectra.gaming.mangohudConfig.enable writes
        nixos.my.desktop.gameOverlay.mangohudConfig = "$HOME/.config/spectra/MangoHud.conf";
        homeManager = {config, ...}: {
            programs.spectra.gaming = {inherit (config.my.desktop.gameOverlay) packages vulkanPackages;};
        };
    };
}
