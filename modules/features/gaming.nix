{self, ...}: {
  flake.nixosModules.gaming = {pkgs, ...}: {
    imports = [
      self.nixosModules.prismlauncher
    ];

    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    programs = {
      steam = {
        enable = true;
        extraCompatPackages = with pkgs; [
          proton-ge-bin
        ];
        remotePlay.openFirewall = true;
      };

      gpu-screen-recorder = {
        enable = true;
        ui.enable = true;
      };

      gamemode.enable = true;

      gamescope = {
        enable = true;
        capSysNice = false;
      };
    };

    services = {
      sunshine = {
        enable = true;
        autoStart = false;
        capSysAdmin = true;
        openFirewall = true;
      };

      udev.extraRules = ''
        ATTRS{name}=="Sony Interactive Entertainment Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
        ATTRS{name}=="Wireless Controller Touchpad", ENV{LIBINPUT_IGNORE_DEVICE}="1"
      '';
    };

    environment.systemPackages = with pkgs; [
      steam-run
      heroic

      mangohud
      protonplus

      eden
      cemu

      (osu-lazer-bin.override {nativeWayland = true;})

      olympus

      clonehero
      yarg

      goverlay
    ];
  };
}
