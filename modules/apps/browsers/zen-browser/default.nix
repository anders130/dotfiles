{
    dots,
    inputs,
    ...
}: {
    flake-file.inputs = {
        zen-browser.url = "github:0xc000022070/zen-browser-flake";
        firefox-addons.url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
    };

    dots.apps.provides.zen-browser = {
        includes = with dots; [
            apps.provides.browser
            desktop.provides.window-rules
            desktop.provides.live-theming
        ];
        nixos.nixpkgs.overlays = [inputs.firefox-addons.outputs.overlays.default];
        homeManager = {
            config,
            lib,
            pkgs,
            ...
        }: let
            live = config.my.desktop.liveTheming;
        in {
            imports = [inputs.zen-browser.homeModules.beta];
            config = {
                stylix.targets.zen-browser = {
                    enableCss = true;
                    profileNames = builtins.attrNames config.my.zen.profiles;
                };
                my.desktop.liveTheming.apps = ["zen" "zen-web"];
                programs.zen-browser = {
                    enable = true;
                    # the flake's default, with the live loader (Zen reads it beside its real binary)
                    unwrappedPackage = lib.mkIf live.enable (
                        live.wrap "zen"
                        (inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta-unwrapped.override {
                            inherit (config.programs.zen-browser) policies enablePrivateDesktopEntry;
                        })
                    );
                    setAsDefaultBrowser = true;
                    languagePacks = ["en-US" "de-DE"];
                    policies = {
                        AutofillAddressEnabled = true;
                        AutofillCreditCardEnabled = false;
                        DisableAppUpdate = true;
                        DisableFeedbackCommands = true;
                        DisableFirefoxStudies = true;
                        DisablePocket = true;
                        DisableTelemetry = true;
                        DontCheckDefaultBrowser = true;
                        NoDefaultBookmarks = true;
                        OfferToSaveLogins = false;
                        EnableTrackingProtection = {
                            Value = true;
                            Locked = true;
                            Cryptomining = true;
                            Fingerprinting = true;
                        };
                    };
                };
                my.desktop.windowRules = {
                    zen = {
                        match = "zen.*";
                        opacity = "blur";
                    };
                    bitwarden-extension = {
                        matchType = "title";
                        match = ''^(Extension: \(Bitwarden Password Manager\) - Bitwarden — Zen Browser)$'';
                        noScreenShare = true;
                    };
                    picture-in-picture = {
                        matchType = "initial_title";
                        match = "Picture-in-Picture";
                        float = true;
                        size = "1280 720";
                    };
                };
            };
        };
    };
}
