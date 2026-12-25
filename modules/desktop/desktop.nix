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

                browser # personal search engines
                discord
                element
                qutebrowser
                signal
                youtube-music
            ]);

        nixos = let
            # start once Spectra's sign-ins are done (spectra-signed-in.target)
            afterSignIn = cmd: "spectra after-unlock -- ${cmd}";
        in {
            my.desktop.autostart = [
                {
                    command = afterSignIn "signal-desktop --start-in-tray";
                    afterKeyringUnlock = true;
                }
                {
                    delay = 1.0;
                    command = "noisetorch -i";
                }
                {
                    command = afterSignIn "vesktop --start-minimized";
                    afterTray = true;
                }
                {
                    command = "ssh-add-all-keys";
                    isApp = false;
                }
            ];
        };
    };
}
