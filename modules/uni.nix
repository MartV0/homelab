{ pkgs, pkgs-unstable, lib, config, ... }:
{
  imports = [ ];

  options.desktop.uni.enable = lib.mkOption {
    default = true;
    type = lib.types.bool;
  };

  config = lib.mkIf config.desktop.uni.enable {
    environment.systemPackages = with pkgs; [
      jetbrains.idea
      java-language-server
      jdk21
      maven
      teams-for-linux
      pandoc
      texliveFull
      python313Packages.pygments # needed for minted latex package
      texlivePackages.texments
      texlivePackages.unfonts-extra
      ipe
    ] ++ [ pkgs-unstable.zotero ];

    virtualisation.docker.rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };
}
