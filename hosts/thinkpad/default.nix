{
    den,
    dots,
    ...
}: {
    den.hosts.x86_64-linux.thinkpad = {
        hostName = "jesse-thinkpad";
        users.jesse = {};
        hyprland.ttyAutostart = true;
        disko.readmeInstall = false; # nixos-anywhere, see readme.nix
    };
    den.aspects.thinkpad = {
        readme.intro = "This is the configuration of my personal laptop, a Lenovo ThinkPad E14 Gen 7 (Intel).";
        includes = with den.aspects; [
            dots.desktop.provides.spectra
            desktop

            dev

            fprint

            (den.batteries.tty-autologin "jesse")
        ];

        nixos = {
            system.stateVersion = "26.11";

            my.desktop.monitors.eDP-1 = {
                isMain = true;
                resolution = "1920x1200";
                refreshRate = 60;
            };

            programs.spectra.laptop.enable = true;

            hardware.bluetooth.enable = true;

            services.openssh = {
                enable = true;
                settings = {
                    PasswordAuthentication = false;
                    KbdInteractiveAuthentication = false;
                };
            };
            users.users.jesse.openssh.authorizedKeys.keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN4fLfoAIHuVXS3tzzbw8x8P1N+Ju2uj3LmqCFs5eTiy"
            ];

            services = {
                power-profiles-daemon.enable = true;
                upower.enable = true;
                thermald.enable = true;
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
