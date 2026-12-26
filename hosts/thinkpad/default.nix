{den, ...}: {
    den.hosts.x86_64-linux.thinkpad = {
        hostName = "jesse-thinkpad";
        users.jesse = {};
        hyprland.ttyAutostart = true;
        disko.readmeInstall = false;
    };
    den.aspects.thinkpad = {
        readme.intro = "This is the configuration of my personal laptop, a Lenovo ThinkPad E14 Gen 7 (Intel).";
        includes = with den.aspects; [
            spectra
            desktop
            laptop

            dev
            home-vpn

            fingerprint

            (den.batteries.tty-autologin "jesse")
        ];

        nixos = {
            system.stateVersion = "26.11";
            my.homeVpn.configFile = ./home-vpn.conf;

            my.desktop.monitors.eDP-1 = {
                isMain = true;
                resolution = "1920x1200";
                refreshRate = 60;
            };

            services = {
                openssh = {
                    enable = true;
                    settings = {
                        PasswordAuthentication = false;
                        KbdInteractiveAuthentication = false;
                    };
                };
                thermald.enable = true;
            };
            users.users.jesse.openssh.authorizedKeys.keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN4fLfoAIHuVXS3tzzbw8x8P1N+Ju2uj3LmqCFs5eTiy"
            ];
        };

        homeManager = {
            programs.spectra.nextcloud = {
                settings.sync = {
                    folders = [
                        {
                            local = "~/Documents";
                            remote = "/Documents";
                        }
                        {
                            local = "~/Pictures";
                            remote = "/Photos";
                        }
                    ];
                };
            };
        };
    };
}
