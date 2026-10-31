{...}: {
  flake.nixosModules.sound = {...}: {
    # Enable bluetooth and bluetooth services
    hardware.bluetooth.enable = true;
    services.blueman.enable = true;

    # Enable sound with pipewire.
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      systemWide = false;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      # Enable JACK via Pipewire.
      jack.enable = true;
    };
  };

  flake.homeModules.pipewire-dual-output = {...}: {
    services.pipewire.clientConfigs = {
      "90-combine-sink" = {
        "context.modules" = [
          {
            name = "libpipewire-module-combine-stream";
            args = {
              "combine.mode" = "sink";
              "node.name" = "combine_sink";
              "node.description" = "Combined Stream Output";
              "combine.latency-compensate" = true;
              "combine.props"."audio-position" = ["FL" "FR"];
              "stream.rules" = [
                {
                  matches = [
                    {"node.name" = "~alsa_output.*";}
                    {"node.name" = "~alsa_output.*";}
                  ];
                  actions."create-stream" = {};
                }
              ];
            };
          }
        ];
      };
    };
  };
}
