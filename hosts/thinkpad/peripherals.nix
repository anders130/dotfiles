{
    # only what is usable shows up, with a plain name
    den.aspects.thinkpad.nixos.services.pipewire.wireplumber.extraConfig."90-peripherals" = let
        card = "pci-0000_00_1f.3-platform-skl_hda_dsp_generic";
        name = n: {
            "device.description" = n;
            "device.nick" = n;
            "node.description" = n;
            "node.nick" = n;
        };
        rename = match: n: {
            matches = [match];
            actions.update-props = name n;
        };
        hide = match: {
            matches = [match];
            actions.update-props."node.disabled" = true;
        };
        hideDevice = match: {
            matches = [match];
            actions.update-props."device.disabled" = true;
        };
    in {
        "monitor.alsa.rules" = [
            (rename {"node.name" = "alsa_output.${card}.HiFi__Speaker__sink";} "Speakers")
            (rename {"node.name" = "alsa_input.${card}.HiFi__Mic1__source";} "Microphone")
            (hide {"node.name" = "~alsa_output.${card}.HiFi__HDMI*";})
            (hide {"node.name" = "alsa_input.${card}.HiFi__Mic2__source";})
        ];
        # usb interface 0 is the colour camera, 2 the IR one
        "monitor.v4l2.rules" = [
            (rename {"node.name" = "v4l2_input.pci-0000_00_14.0-usb-0_4_1.0";} "Camera")
            (hideDevice {"device.name" = "~v4l2_device.pci-0000_00_14.0-usb-0_4_1.2*";})
        ];
        "monitor.libcamera.rules" = [
            (rename {"device.name" = "~libcamera_device.*:1.0-04f2:b829";} "Camera")
            (hideDevice {"device.name" = "~libcamera_device.*:1.2-04f2:b829";})
        ];
    };
}
