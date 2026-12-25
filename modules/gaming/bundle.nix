{den, ...}: {
    den.aspects.gaming = {
        includes = with den.aspects; [
            steam
            minecraft
            hytale
            lethal-company
            lsfg-vk
            game-overlay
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
