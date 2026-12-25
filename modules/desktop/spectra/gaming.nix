{...}: {
    den.aspects.spectra = {
        # the file programs.spectra.gaming.mangohudConfig.enable writes
        nixos.my.desktop.gameOverlay.mangohudConfig = "$HOME/.config/spectra/MangoHud.conf";
        homeManager = {config, ...}: {
            programs.spectra.gaming = {inherit (config.my.desktop.gameOverlay) packages vulkanPackages;};
        };
    };
}
