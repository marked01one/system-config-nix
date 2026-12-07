{inputs, ...}: {
  flake.nixosModules.prismlauncher = {pkgs, ...}: {
    environment.systemPackages = [
      # (let
      #   prism = inputs.prismlauncher.packages.${pkgs.stdenv.hostPlatform.system};
      # in
      #   prism.prismlauncher.override {
      #     prismlauncher-unwrapped = prism.prismlauncher-unwrapped.overrideAttrs (old: {
      #       nativeBuildInputs = (old.nativeBuildInputs or []) ++ [pkgs.wrapGAppsHook3];
      #     });
      #   })

      (pkgs.prismlauncher.override {
        additionalLibs = [pkgs.libGL pkgs.libglvnd];
        # Use this if you want native Wayland instead of XWayland:
        glfw3-minecraft = pkgs.glfw3-minecraft; # or glfw-wayland-minecraft
      })
    ];
  };

  flake.homeModules.prismlauncher = {pkgs, ...}: {
    home.packages = [
      inputs.prismlauncher.packages.${pkgs.stdenv.hostPlatform.system}.prismlauncher
    ];
  };
}
