{
    den.aspects.bottles = {
        homeManager = {pkgs, ...}: {
            home.packages = [(pkgs.bottles.override {removeWarningPopup = true;})];
        };
        # TODO: remove once nixpkgs ships a fixed patool and unar builds again (gnustep-base)
        nixos.nixpkgs.overlays = [
            (_: prev: {
                pythonPackagesExtensions =
                    prev.pythonPackagesExtensions
                    ++ [
                        (_: pyprev: {patool = (pyprev.patool.override {unar = prev.emptyDirectory;}).overridePythonAttrs (_: {doCheck = false;});})
                    ];
            })
        ];
    };
}
