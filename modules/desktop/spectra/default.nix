{
    dots,
    inputs,
    ...
}: {
    flake-file.inputs.spectra.url = "git+https://github.com/spectra-org/shell?ref=master";
    # not this flake's own `files` input (a different project)
    flake-follows.exclude = ["spectra.files"];

    dots.desktop.provides.spectra = {
        includes = with dots; [
            desktop.provides.hyprland
            desktop.provides.live-theming
            desktop.provides.accessibility
            desktop.provides.mime
            apps.provides.browser
        ];
        nixos = {config, ...}: {
            imports = [inputs.spectra.nixosModules.default];
            programs.spectra = {
                users = config.users.normalUsers;
                recording.enable = true;
                brightness.enable = true;
                vault.passkeys.enable = true;
                files.portal.enable = true;
            };
            # Files' drives, phones (MTP) and servers go through GVfs
            services.gvfs.enable = true;
            # Connect talks to kdeconnectd, which needs these open
            networking.firewall = rec {
                allowedTCPPortRanges = [
                    {
                        from = 1714;
                        to = 1764;
                    }
                ];
                allowedUDPPortRanges = allowedTCPPortRanges;
            };
        };
        homeManager = {
            config,
            pkgs,
            ...
        }: {
            imports = [inputs.spectra.homeManagerModules.default];
            programs.spectra = {
                files.enable = true;
                connect.enable = true;
            };
            # Connect is the ui; kdeconnectd is its backend
            services.kdeconnect = {
                enable = true;
                package = pkgs.kdePackages.kdeconnect-kde;
                indicator = false;
            };
            my.desktop = {
                sharePicker = config.programs.spectra.sharePicker.binary;
            };
        };
    };
}
