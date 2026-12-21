{den, ...}: {
    den.aspects.jesse-desktop = {
        includes = [den.aspects.amdgpu];
        nixos = {
            config,
            lib,
            ...
        }: {
            boot = {
                initrd = {
                    includeDefaultModules = false;
                    availableKernelModules = [
                        "nvme"
                        "ahci"
                        "thunderbolt"
                    ];
                };
                kernelModules = ["kvm-amd"];
            };

            # the ASMedia USB4 bridge can fail to wake from D3cold and wedge the bus
            services.udev.extraRules = ''
                ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x1b21", ATTR{power/control}="on"
            '';

            networking.useDHCP = lib.mkDefault true;
            hardware.enableRedistributableFirmware = lib.mkDefault true;
            hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
        };
        homeManager.my.btop.rocmSupport = true;
    };
}
