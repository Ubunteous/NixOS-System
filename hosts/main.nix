{ user, ... }:

# Options: config, pkgs, lib, modulesPath, inputs, ...
# Help: man configuration.nix(5) or nixos-help’
{
  ##################
  #     IMPORTS    #
  ##################

  imports = [
    ../core
    ../lab
    ../users
    ../wm
    ../programming
  ];

  #--------------------#
  #        CORE        #
  #--------------------#

  core = {
    enable = true;

    boot.enable = true;
    boot-laptop.enable = true;
    networking.enable = true;
    zfs.enable = true;
    misc.enable = true;

    xserver = {
      enable = true;
      autologin = true;
      displayManager = "sddm"; # sddm, gdm, lightdm
    };

    sound.enable = true;
    system-packages.enable = true;

    kanata.enable = true;
    nix-ld.enable = false;
  };

  #--------------------#
  #         LAB        #
  #--------------------#

  lab = {
    enable = true;
    ssh.enable = false;
    # dataDir = "/run/media/data/";

    # routing.enable = true;
    # hostapd.enable = false;
    # create_ap.enable = true;

    # overview. add widgets once enable other services
    homepage = {
      enable = false; # 8082
      # address = "server.local"; # server.local or localhost
    };

    # minecraft.enable = false;

    ######################
    #     multimedia     #
    ######################

    # shiori.enable = false; # 8080 => 2525 bookmarks
    # kavita.enable = false; # 5000 reading server (library)
    navidrome.enable = false; # 4533

    #####################
    #     streaming     #
    #####################

    # kodi.enable = false; # also defined with home-manager
    # jellyfin.enable = false; # 8096
    # plex.enable = true; # 8096 # localhost:32400/web
    # jellyseer.enable = false; # 5055
    # tautulli.enable = true; # 8181 plex manager
    # komga.enable = true; # 8080/25600 => 8069

    ##################
    #     servarr    #
    ##################

    # promising. conflict with postgresql and torrentClient broken
    # nixflix.enable = false; # http://<service>.nixflix

    radarr.enable = false; # 7878 movies
    bazarr.enable = false; # 6767 subtitles
    sonarr.enable = false; # 8989 tv series
    prowlarr.enable = false; # 9696 indexer

    # readarr.enable = false; # 8787 books
    lidarr.enable = false; # 8686 music

    #################
    #    backup     #
    #################

    borg.enable = false;
    restic.enable = false; # 8000
    # syncoid.enable = true;
    # sanoid.enable = true;
    # rsyncd.enable = true; # claude broke it after v3.4.4
    # filebrowser.enable = false; # 8080 => 8888
    # immich.enable = true; # 3001

    git = {
      enable = false;

      # "gitweb" (/gitweb), "cgit" (/cgit), "gitea" (:3000), null
      webUI = "gitea";
      daemon.enable = false; # 9418
      # repoDir = "/var/www/git";
    };

    syncthing = {
      enable = true; # 8384
      extraSyncDirs = true;
    };

    ######################
    #     monitoring     #
    ######################

    wireshark.enable = true;
    # grafana.enable = true; # 3000 => 3002
    # prometheus.enable = true; # 9090
    # loki.enable = false;

    ######################
    #     containers     #
    ######################

    k3s.enable = false;
    podman.enable = false;
    # virtualbox.enable = false;

    ###################
    #     DNS/VPN     #
    ###################

    # openvpn.enable = true; # broken. fix later
    wireguard.enable = false;
    # blocky.enable = false;

    # dnsmasq.enable = false;
    bind.enable = false;
    unbound.enable = false;
    adguard.enable = false; # 3000 (if needed, set to 3090)

    # fail2ban.enable = true;
    # authelia.enable = true;

    #################
    #   downloads   #
    #################

    qbittorrent.enable = false; # check if still working/up to date

    ################
    #    proxy     #
    ################

    caddy = {
      enable = false; # 2019 (default admin port)
      # domain = "server.local";
    };

    # traefik.enable = false;
    # nginx.enable = true; # proxyPass set to 3002 like grafana
  };

  #--------------------#
  #        USER        #
  #--------------------#

  user = {
    enable = true;
    main.enable = true;

    packages = {
      core.enable = true;
      security.enable = true;
      main.enable = true;
    };

    music.enable = true;
    winbox.enable = true;

    # steam.enable = true;
    # stylix.enable = false;
    # input-remapper.enable = false; # for minecraft

    # disabled for 27.11 update as kdePackages.wacomtablet is deprecated. fix later when needed
    visual_art = {
      enable = false;
      wacom_kernel = true;
    };
  };

  #--------------------#
  #         HOME       #
  #--------------------#

  home-manager = {
    extraSpecialArgs.user = "${user}";

    useUserPackages = true;
    useGlobalPkgs = true;
    backupFileExtension = "backup";
    # sharedModules = [ nur.hmModules.nur ];

    users.${user} = {
      imports = [ ../home ];

      config.home = {
        enable = true;

        firefox = {
          enable = true; # nur missing without osConfig
          on-nixos = true;
        };

        # needs nix-ld
        # not necessary now that plugins are packages
        godot.enable = true;
        # helix.enable = false;

        gallery-dl.enable = false;
        git.enable = true;
        mime.enable = true;
        dunst.enable = true;
        picom.enable = true;
        themes.enable = true;
        flameshot.enable = true;
        xautolock.enable = true;
        redshift.enable = true; # see config for activation
        # kodi.enable = false;

        emacs.enable = false;
        vscode.enable = false;

        nix-direnv.enable = false;
        xdg-user-dir.enable = false;

        terminal = {
          enable = true;

          zsh.enable = true;
          wezterm.enable = true;

          ghostty.enable = false;

          bash.enable = false;
          alacritty.enable = false;

          fish.enable = false;
          kitty.enable = true;

          ssh.enable = false;
        };

        neovim = {
          enable = true;
          distro = "lazy"; # "nix", "lazy" or "Lazy"

          which-key.enable = true;
          appearance.enable = true;
          languages.enable = true;

          search.enable = true;
          utilities.enable = true;
          passive.enable = true;

          git.enable = true;
          lsp.enable = true;

          # completion, format, test, snippet
          misc.enable = true;
        };

        mail = {
          enable = true;
          thunderbird.enable = true;
        };

        music = {
          enable = true;

          tal.enable = true;
          u-he.enable = true;
          zebra-legacy.enable = true;
          apulsoft.enable = true;
          tdr.enable = true; # mostly demo. GE versions urls are hidden
          auburn.enable = true; # mostly freebies. huge/slow downloads
          ob-xf.enable = true;
          toneboosters.enable = true; # huge archive with every plugin (250mb)
          madrona.enable = true;
          tx16wx.enable = true;

          # glitch.enable = false; # not resizable
          # reaimgui.enable = true; # not needed anymore
        };

        dots.enable = true;
      };
    };
  };

  #------------------------#
  #        LANGUAGES       #
  #------------------------#

  languages = {
    enable = true;

    python.enable = true;
    godot.enable = true;
    csharp.enable = false;

    nix.enable = true;
    lua.enable = false;

    c.enable = false;
    # typst.enable = false;
    latex.enable = true;
    haskell.enable = false;

    go.enable = false;
    rust.enable = false;
    java.enable = false;
    postgresql.enable = false;
    sqlite.enable = true;

    javascript = {
      enable = true;
      addTypescript = false;
    };

    guile.enable = false;
    janet.enable = true;
    clojure.enable = true;
    elixir.enable = false;
    kotlin.enable = false;
    common-lisp.enable = true;

    # only adds lsp/fmt/lint
    shell.enable = false;
    scss.enable = true;
    # yaml.enable = true;
  };

  #--------------------#
  #          WM        #
  #--------------------#

  wm = {
    enable = true;

    # none+xmonad/qtile or cinnmon/hyprland
    main = "none+xmonad";
    # main = "cinnamon";

    display_backend = "x11"; # x11 or wayland

    xmonad.enable = true;
    qtile.enable = false;

    cinnamon.enable = false;
    leftwm.enable = false;
    sway.enable = false;
    hyprland.enable = false;
  };

  #------------#
  #    Misc    #
  #------------#

  ## NOT useful for the time being => gnupg.agent useful with mail
  # Some programs need SUID wrappers, can be configured further or are started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # Documentation: man configuration.nix
  # Documentation (web): https://nixos.org/nixos/options.html
  system.stateVersion = "22.05"; # Do not change this value
}
