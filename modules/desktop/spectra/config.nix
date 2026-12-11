{
    dots.desktop.provides.spectra.homeManager = {
        config,
        lib,
        osConfig,
        ...
    }: {
        programs.spectra = {
            shell.enable = true;
            shell.settings = {
                notifications = {
                    enable = true;
                    history.place = "drawer";
                };
                launcher.hidden = config.my.desktop.hiddenApps;
                bar = {
                    # chips that come and go first, so they don't shift the rest
                    entries =
                        ["workspaces" "spacer" "privacy" "modes" "home" "tray:chat" "tray"]
                        ++ lib.optional osConfig.programs.spectra.laptop.enable "status"
                        ++ ["audio" "nextcloud" "connect" "clock"];
                    privacy.show = "used";
                    audio = {
                        step = 0.05;
                        max = 1.5;
                    };
                    tray = {
                        rest_collapsed = true;
                        menu_icons = "glyphs";
                        tint = "spread";
                        groups = [
                            {
                                name = "chat";
                                categories = ["InstantMessaging"];
                            }
                        ];
                    };
                };
                lock = {
                    at_start = true;
                    entries = ["clock" "date" "password" "weather" "battery" "media" "calendar" "notifications"];
                    privacy.notifications = "full";
                };
                monitors.media = "left-of-main";
                clock.widget = {
                    enable = true;
                    monitor = "right-of-main";
                };
                compat.caelestia_shortcuts = true;
                polkit.enable = true;
                welcome.extra = lib.optional osConfig.services.tailscale.enable {
                    name = "Tailscale is up";
                    check = ["${lib.getExe osConfig.services.tailscale.package}" "status"];
                    fix = "sudo tailscale up";
                };
                weather.widget = {
                    monitor = "left-of-main";
                    follow = "covered";
                    place = "dock";
                    position = "top-right";
                    look = "tiles";
                    hours = "curve";
                };
                media.widget = {
                    monitor = "left-of-main";
                    place = "dock";
                    position = "bottom-right";
                    look = "app";
                    switcher = "bubbles";
                };
                sharing.indicator = {
                    frame = true;
                    frame_monitors = "shared";
                };
            };
            calendar = {
                enable = true;
                settings = {
                    enable = true;
                    widget = {
                        monitor = "left-of-main";
                        enable = true;
                        place = "dock";
                        dock = "panel";
                        position = "top-right";
                    };
                };
            };
            music = {
                enable = true;
                settings = {
                    enable = true;
                    lyrics.online = true;
                };
            };
            home = {
                enable = true;
                settings = {
                    area = "bedroom";
                    entities.show_unavailable = false;
                    overview.place = "window";
                };
            };
        };
    };
}
