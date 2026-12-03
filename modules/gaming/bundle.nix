{dots, ...}: {
    dots.gaming = {
        includes = with dots; [
            gaming.provides.steam
            gaming.provides.minecraft
            gaming.provides.hytale
            gaming.provides.lethal-company
            gaming.provides.lsfg-vk
            desktop.provides.game-overlay
        ];
        homeManager = {pkgs, ...}: {
            home.packages = with pkgs; [
                lutris

                # other games
                space-cadet-pinball
                supertuxkart
                vintagestory
            ];
            my.desktop.gameOverlay = {
                packages = [pkgs.vintagestory];
                vulkanPackages = [pkgs.lutris];
            };
        };
    };
}
