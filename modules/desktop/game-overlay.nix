{
    dots.desktop.provides.game-overlay = {
        nixos = {lib, ...}: {
            options.my.desktop.gameOverlay.mangohudConfig = lib.mkOption {
                type = lib.types.nullOr lib.types.str;
                default = null;
                description = "MangoHud config file Steam's games run with; null: no MangoHud.";
            };
        };
        homeManager = {lib, ...}: {
            options.my.desktop.gameOverlay = {
                packages = lib.mkOption {
                    type = lib.types.listOf lib.types.package;
                    default = [];
                    description = "Games, and launchers whose games inherit the environment, a desktop's game overlay may measure.";
                };
                vulkanPackages = lib.mkOption {
                    type = lib.types.listOf lib.types.package;
                    default = [];
                    description = "As `packages`, for launchers whose own UI shouldn't be hooked (only their Vulkan games).";
                };
            };
        };
    };
}
