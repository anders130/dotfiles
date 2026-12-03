{dots, ...}: {
    dots.gaming.provides.steam = {
        includes = [dots.desktop.provides.game-overlay];
        nixos = {
            config,
            lib,
            pkgs,
            ...
        }: let
            mangohud = config.my.desktop.gameOverlay.mangohudConfig;
        in {
            programs.steam = {
                enable = true;
                remotePlay.openFirewall = true;
                localNetworkGameTransfers.openFirewall = true;
                gamescopeSession.enable = true;
                package = pkgs.steam.override {
                    extraPkgs = pkgs: [pkgs.attr] ++ lib.optional (mangohud != null) pkgs.mangohud;
                    extraProfile = lib.optionalString (mangohud != null) ''
                        export MANGOHUD=1 MANGOHUD_CONFIGFILE="${mangohud}"
                    '';
                };
                extraCompatPackages = with pkgs; [
                    proton-ge-bin
                    protontricks
                ];
            };
            programs.gamemode.enable = true;
        };
    };
}
