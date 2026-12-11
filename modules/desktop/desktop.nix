{
    den,
    dots,
    ...
}: {
    den.aspects.desktop = {
        includes =
            (with dots.desktop.provides; [
                mime
                autostart
                monitors
                hidden-apps
            ])
            ++ (with den.aspects; [
                theming

                audio
                printing

                bitwarden
                browser # personal search engines
                discord
                element
                qutebrowser
                signal
                youtube-music
            ]);

        nixos = {
            config,
            lib,
            pkgs,
            ...
        }: let
            spectra = config.programs ? spectra;
        in {
            my.desktop.autostart =
                [
                    {
                        command = "signal-desktop --start-in-tray";
                        afterKeyringUnlock = true;
                    }
                    {
                        delay = 1.0;
                        command = "noisetorch -i";
                    }
                    {
                        command = "vesktop --start-minimized";
                        afterTray = true;
                    }
                    {
                        command = "ssh-add-all-keys";
                        isApp = false;
                    }
                ]
                # Spectra syncs Nextcloud itself (programs.spectra.nextcloud).
                ++ lib.optional (!spectra) {
                    command = "nextcloud --background";
                    afterKeyringUnlock = true;
                };
            my.nautilus.terminal = "kitty";

            environment.systemPackages = [
                (pkgs.writeShellScriptBin "autostart" ''
                    # hardware stuff
                    xrandr --output ${config.my.desktop.mainMonitor} --primary
                '')
            ];
        };
    };
}
