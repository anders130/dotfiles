{
    den.aspects.intelgpu.nixos = {
        lib,
        pkgs,
        ...
    }: {
        hardware.graphics = {
            enable = lib.mkDefault true;
            enable32Bit = lib.mkDefault true;
            extraPackages = with pkgs; [
                intel-media-driver
                vpl-gpu-rt
                intel-compute-runtime
            ];
        };
        boot.initrd.kernelModules = ["xe"];
        environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
    };
}
