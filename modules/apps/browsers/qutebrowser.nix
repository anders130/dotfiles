{den, ...}: {
    den.aspects.qutebrowser = {
        includes = [den.aspects.browser];
        # TODO: remove once nixpkgs pykeepass tests pass with pyotp 2.12+
        nixos.nixpkgs.overlays = [
            (_: prev: {
                pythonPackagesExtensions =
                    prev.pythonPackagesExtensions
                    ++ [
                        (_: pyprev: {pykeepass = pyprev.pykeepass.overridePythonAttrs (_: {doCheck = false;});})
                    ];
            })
        ];
        homeManager = {
            config,
            lib,
            ...
        }: let
            cfg = config.my.browser;
            # qutebrowser uses {} as the query placeholder instead of vimium's %s
            quteUrl = url: lib.replaceStrings ["%s"] ["{}"] url;
        in {
            programs.qutebrowser = {
                enable = true;
                enableDefaultBindings = true;
                searchEngines =
                    (lib.optionalAttrs (cfg.searchEngines ? ${cfg.defaultSearchEngine}) {
                        DEFAULT = quteUrl cfg.searchEngines.${cfg.defaultSearchEngine}.url;
                    })
                    // lib.mapAttrs (_: e: quteUrl e.url) cfg.searchEngines;
                extraConfig = ''
                    # hide stuff
                    config.bind('xs', 'config-cycle statusbar.show always never')
                    config.bind('xt', 'config-cycle tabs.show always never')
                    config.bind('xx', 'config-cycle tabs.show always never;; config-cycle statusbar.show always never')

                    # swap dark/light mode
                    config.bind('xd', 'config-cycle colors.webpage.darkmode.enabled true false')
                '';
                settings = {
                    tabs.position = "left";
                    # hidden by default; toggle with xt / xx
                    tabs.show = "never";
                    colors.webpage.darkmode.enabled = true;
                };
            };
            my.desktop.liveTheming.apps = ["qutebrowser"];
            my.desktop.windowRules.qutebrowser = {
                match = "org.qutebrowser.qutebrowser";
                opacity = "blur";
            };
        };
    };
}
