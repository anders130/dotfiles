{den, ...}: {
    den.hosts.x86_64-linux.workstation = {
        users.jesse = {};
        hyprland.ttyAutostart = true;
    };
    den.aspects.workstation = {
        readme.intro = "This is the configuration for my work laptop.";
        includes = with den.aspects; [
            spectra
            desktop
            laptop

            dev
            work
            home-vpn

            amdgpu
            displaylink
            fingerprint

            obs
            virt-manager

            (den.batteries.tty-autologin "jesse")
        ];

        nixos = {
            system.stateVersion = "24.05";
            my.homeVpn.configFile = ./home-vpn.conf;

            my.desktop.monitors.eDP-1 = {
                isMain = true;
                resolution = "1920x1200";
                refreshRate = 60;
            };
        };

        homeManager = {
            programs.spectra.nextcloud = {
                settings.sync = {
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
        };
    };
}
