{
    den,
    inputs,
    ...
}: {
    flake-file.inputs.spectra.url = "git+https://github.com/spectra-org/shell?ref=master";
    # not this flake's own `files` input (a different project)
    flake-follows.exclude = ["spectra.files"];

    den.aspects.spectra = {
        includes = with den.aspects; [
            hyprland
            mime
            browser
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
            services.gvfs.enable = true;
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
