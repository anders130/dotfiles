{
    inputs,
    den,
    dots,
    ...
}: {
    flake-file.inputs.nixcord.url = "github:kaylorben/nixcord";

    den.aspects.discord = {
        includes = [(den.batteries.insecure ["pnpm-10.29.2"]) den.aspects.desktop-entries dots.desktop.provides.live-theming dots.desktop.provides.accessibility];
        nixos = {pkgs, ...}: {
            my.desktop-entries.vesktop = {
                package = "vesktop";
                name = "discord";
                desktopName = "Discord";
                exec = "vesktop %U";
                icon = "${pkgs.discord}/share/icons/hicolor/256x256/apps/discord.png";
                startupWMClass = "vesktop";
                genericName = "Internet Messenger";
                keywords = ["discord" "vencord" "vesktop"];
                categories = ["Network" "InstantMessaging" "Chat"];
            };
        };
        homeManager = {
            config,
            lib,
            pkgs,
            ...
        }: let
            flags = lib.optional config.my.desktop.accessibility.enable "--force-renderer-accessibility";
            static = !config.my.desktop.liveTheming.enable;
        in {
            imports = [inputs.nixcord.homeModules.nixcord];
            config = {
                my.desktop.liveTheming.apps = ["vesktop"];
                stylix.targets.nixcord.enable = false;
                # vesktop rewrites its settings, so hm backups would pile up and block activation
                home.file = lib.genAttrs [
                    "${config.home.homeDirectory}/.config/vesktop/settings.json"
                    "${config.home.homeDirectory}/.config/vesktop/settings/settings.json"
                ] (_: {force = true;});
                programs.nixcord = {
                    enable = true;
                    config = {
                        plugins = {
                            fakeNitro.enable = true;
                            mutualGroupDms.enable = true;
                            blurNsfw.enable = true;
                            volumeBooster.enable = true;
                        };
                    };
                    discord = {
                        enable = false;
                        vencord.enable = false;
                    };
                    vesktop = {
                        enable = true;
                        # overrideAttrs, not a wrapper: nixcord calls .override on it
                        package =
                            if flags == []
                            then pkgs.vesktop
                            else
                                pkgs.vesktop.overrideAttrs (prev: {
                                    postFixup =
                                        (prev.postFixup or "")
                                        + ''
                                            wrapProgram $out/bin/vesktop --add-flags ${lib.escapeShellArg (lib.escapeShellArgs flags)}
                                        '';
                                });
                        settings = {
                            minimizeToTray = "on";
                            discordBranch = "stable";
                            arRPC = "on";
                            splashColor = lib.mkIf static "#${config.lib.stylix.colors.base05}";
                            splashBackground = lib.mkIf static "#${config.lib.stylix.colors.base00}";
                            splashTheming = true;
                            checkUpdates = false;
                            disableMinSize = true;
                            nativeTitleBar = true;
                            tray = true;
                            hardwareAcceleration = true;
                            firstLaunch = false;
                        };
                    };
                };
            };
        };
    };
}
