{
    dots.desktop.provides.accessibility.homeManager = {lib, ...}: {
        options.my.desktop.accessibility.enable = lib.mkEnableOption "apps exposing their UI to assistive technology (screen readers, a password manager's autofill)";
    };
}
