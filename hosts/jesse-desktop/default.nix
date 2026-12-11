{
    den,
    dots,
    ...
}: {
    den.hosts.x86_64-linux.jesse-desktop = {
        users.jesse = {};
        hyprland = {
            ttyAutostart = true;
            primaryGpuPci = "0000:03:00.0"; # dGPU
        };
    };
    den.aspects.jesse-desktop = {
        readme.intro = "This is the configuration of my main computer.";
        includes = with den.aspects; [
            dots.desktop.provides.spectra
            desktop

            dev
            work
            dots.gaming
            bottles

            kdeconnect
            winapps
            obs
            virt-manager
            zapzap

            openrgb
            (den.batteries.tty-autologin "jesse")
        ];

        nixos = {
            pkgs,
            self',
            ...
        }: {
            system.stateVersion = "26.11";

            services.openssh.enable = true;

            my = {
                nix.daemon.enableLimit = true;
                desktop.autostart = [
                    "sleep 2 && zapzap --hideStart"
                ];
            };

            nix.settings.download-speed = 6250; # limit download speed to 50 Mbps

            environment.systemPackages = with pkgs; [
                plex-desktop
                (self'.packages.send-media.override {
                    sshAddress = "admin@192.168.178.6";
                })
            ];

            boot.kernel.sysctl = {
                "fs.inotify.max_user_watches" = 524288;
                "fs.inotify.max_user_instances" = 1024;
            };
        };

        homeManager = {
            programs.spectra.nextcloud = {
                enable = true;
                settings.sync = {
                    hidden = true;
                    folders = [
                        {
                            local = "~/Documents";
                            remote = "/Documents";
                        }
                        {
                            local = "~/Pictures";
                            remote = "/Photos";
                        }
                        {
                            local = "~/Music";
                            remote = "/Music";
                        }
                        {
                            local = "~/Videos";
                            remote = "/Videos";
                        }
                    ];
                };
            };
        };
    };
}
