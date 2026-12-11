{
    dots.desktop.provides.spectra = {
        nixos.programs.spectra.vault.autofill = {
            enable = true;
            qt = true;
        };
        homeManager = {config, ...}: {
            programs.spectra.vault = {
                enable = true;
                autofill.enable = true;
                autofill.qutebrowser = config.programs.qutebrowser.enable;
                passkeys.enable = true;
                browser.enable = true;
                settings.unlock.fingerprint.enable = true;
            };
            # apps expose their login fields to the autofill only with this
            my.desktop.accessibility.enable = true;
            my.browser.extensions = [config.programs.spectra.vault.browser.extension];
        };
    };
}
