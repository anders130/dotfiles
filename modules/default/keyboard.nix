{den, ...}: {
    den.aspects.keyboard.nixos = {
        config,
        lib,
        ...
    }: let
        inherit (builtins) concatStringsSep filter head;
        inherit (lib) unique mapAttrsToList;
        userLayouts =
            config.home-manager.users
            |> mapAttrsToList (_: u: u.home.keyboard.layout)
            |> filter (l: l != null && l != "");
        # "us" first: the console and display manager default
        allLayouts = unique (["us"] ++ userLayouts);
    in {
        services.xserver.xkb.layout = concatStringsSep "," allLayouts;
        console.keyMap = head allLayouts;
    };
    den.default.includes = [den.aspects.keyboard];
}
