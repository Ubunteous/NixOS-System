{
  config,
  lib,
  pkgs,
  user,
  ...
}:

with lib;
let
  cfg = config.home.themes;
  homecfg = config.home;
in
  {
	options.home.themes = {
      enable = mkEnableOption "Enable support for themes";
  };

  config = mkIf (homecfg.enable && cfg.enable) {
    ##############
    #   THEMES   #
    ##############

    # adapta-gtk-theme
    # arc-theme
    # dracula-theme
    # nordic # also available on firefox
    # papirus-icon-theme

    dconf.settings = {
      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
      };
    };

    gtk = {
      enable = true;

      theme = {
        # name = "Arc-Dark";
        # package = pkgs.arc-theme;
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
      iconTheme = {
        name = "Papirus-Dark";
        package = pkgs.papirus-icon-theme;
      };
      font = {
        name = "Noto Sans";
        package = pkgs.noto-fonts;
      };
      cursorTheme = {
        size = 36;
        name = "Nordzy-cursors";
        package = pkgs.nordzy-cursor-theme;
      };

      # required since v26.05 as home-manager is too hold
      # use config.gtk.theme for the old behaviour, null for the new one
      # gtk4.theme = null;

      gtk3.extraConfig = {
        gtk-application-prefer-dark-theme = 1;
      };

      gtk4 = {
        extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };
    };
  };
}
