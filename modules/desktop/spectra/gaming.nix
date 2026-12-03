{dots, ...}: {
    dots.desktop.provides.spectra = {
        includes = [dots.desktop.provides.game-overlay];
        # the file programs.spectra.gaming.mangohudConfig.enable writes
        nixos.my.desktop.gameOverlay.mangohudConfig = "$HOME/.config/spectra/MangoHud.conf";
        homeManager = {config, ...}: {
            programs.spectra.gaming = {inherit (config.my.desktop.gameOverlay) packages vulkanPackages;};
        };
    };
}
