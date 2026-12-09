{den, ...}: {
    den.aspects.thinkpad = {
        includes = [den.aspects.intelgpu];
        nixos = {
            config,
            lib,
            ...
        }: {
            boot = {
                initrd.availableKernelModules = [
                    "nvme"
                    "sd_mod"
                    "thunderbolt"
                    "usb_storage"
                    "xhci_pci"
                ];
                kernelModules = ["kvm-intel"];
            };

            networking.useDHCP = lib.mkDefault true;
            hardware = {
                enableRedistributableFirmware = lib.mkDefault true;
                cpu.intel.npu.enable = true;
                cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
            };
        };
    };
}
