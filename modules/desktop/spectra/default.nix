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
        };
        homeManager = {config, ...}: {
            imports = [inputs.spectra.homeManagerModules.default];
            programs.spectra = {
                files.enable = true;
                connect.enable = true;
            };
            my.desktop = {
                sharePicker = config.programs.spectra.sharePicker.binary;
                mime.fileManager = ["spectra-files" "app" "toggle"];
            };
        };
    };
}
