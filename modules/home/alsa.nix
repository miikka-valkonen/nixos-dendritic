{
  flake.modules.homeManager.alsa = {
    pkgs,
    ...
  }: {
    home.packages = pkgs.lib.mkAfter [
      pkgs.alsa-utils
      pkgs.alsa-plugins
      pkgs.pulseaudio
    ];

    home.sessionVariables.PULSE_SERVER = "unix:/mnt/wslg/PulseServer";
    home.sessionVariables.ALSA_PLUGIN_DIR = "${pkgs.alsa-plugins}/lib/alsa-lib";

    home.file.".asoundrc".text = ''
      pcm_type.pulse {
        libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_pcm_pulse.so
      }

      pcm.!default {
        type pulse
      }

      ctl_type.pulse {
        libs.native = ${pkgs.alsa-plugins}/lib/alsa-lib/libasound_module_ctl_pulse.so
      }

      ctl.!default {
        type pulse
      }
    '';
  };
}
