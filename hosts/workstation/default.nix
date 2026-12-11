{
    den,
    dots,
    ...
}: {
    den.hosts.x86_64-linux.workstation = {
        users.jesse = {};
        hyprland.ttyAutostart = true;
    };
    den.aspects.workstation = {
        readme.intro = "This is the configuration for my work laptop.";
        includes = with den.aspects; [
            dots.desktop.provides.spectra
            desktop

            dev
            work

            amdgpu
            displaylink
            fprint

            kdeconnect
            obs
            virt-manager
            dots.desktop.provides.nwg-displays

            (den.batteries.tty-autologin "jesse")
        ];

        nixos = {
            system.stateVersion = "24.05";

            my = {
                desktop.monitors.eDP-1 = {
                    isMain = true;
                    resolution = "1920x1200";
                    refreshRate = 60;
                };
            };

            programs.spectra.laptop.enable = true;

            hardware.bluetooth.enable = true;

            services = {
                power-profiles-daemon.enable = true;
                upower.enable = true;
            };
        };

        homeManager = {
            programs.spectra.nextcloud = {
                enable = true;
                settings.sync = {
                    hidden = true;
                    folders = [
                        {
                            local = "~/Nextcloud";
                            remote = "/";
                        }
                        {
                            local = "~/Pictures/Wallpapers";
                            remote = "/Photos/Wallpapers";
                        }
                    ];
                };
            };
            my.hyprland = {
                animations.enable = false;
                transparency.enable = false;
            };
        };
    };
}
