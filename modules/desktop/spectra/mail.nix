{inputs, ...}: {
    flake-file.inputs.spectra-mail.url = "github:spectra-org/mail";
    flake-file.inputs.spectra-mail.inputs = {
        kit.follows = "spectra/kit";
        contacts.inputs.kit.follows = "spectra/kit";
    };

    dots.desktop.provides.spectra.homeManager = {
        imports = [inputs.spectra-mail.homeManagerModules.default];
        programs.spectra.mail = {
            enable = true;
            proton.runBridge = true;
            settings.compose.spellcheck = ["en_US" "de_DE"];
        };
    };
}
