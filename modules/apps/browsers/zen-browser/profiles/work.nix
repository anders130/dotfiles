{dots, ...}: {
    flake-file.inputs.clock-mate.url = "github:clock-mate/extension";
    den.aspects.zen-work = {
        includes = [dots.apps.provides.zen-browser];
        homeManager = {
            inputs',
            pkgs,
            ...
        }: let
            profile = "work";
            # own app id, so it can be told apart from personal Zen
            app = "zen-${profile}";
        in {
            my.zen.profiles.${profile} = {
                id = 1;
                extraExtensions = [inputs'.clock-mate.packages.default];
            };
            home.packages = [
                (pkgs.writeShellScriptBin app ''
                    exec zen-beta --name ${app} -P ${profile} "$@"
                '')
            ];
            xdg.desktopEntries.zenWork = {
                name = "Zen Work";
                genericName = "Web Browser";
                exec = "${app} %U";
                icon = "zen-browser";
                terminal = false;
                categories = ["Application" "Network" "WebBrowser"];
                mimeType = ["text/html" "text/xml"];
                settings.StartupWMClass = app;
            };
        };
    };
}
