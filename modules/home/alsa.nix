{
  flake.modules.homeManager.alsa = {
    pkgs,
    ...
  }: {
    home.packages = pkgs.lib.mkAfter [pkgs.alsa-utils];
  };
}
