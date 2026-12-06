{ inputs, pkgs, ... }:
let
  lmmx3 = pkgs.fetchFromGitHub {
    owner = "Yulljie";
    repo = "LMMX3";
    rev = "584ffda";
    hash = "sha256-01xKuMAPGJjQ+iWfIn7XxP2ioRLLk+cbOSn8pNScjow";
  };
  soundfonts = pkgs.symlinkJoin {
    name = "soundfonts";
    paths = with pkgs; [
      soundfont-generaluser-gs
      soundfont-fluid
      soundfont-arachno
    ];
  };
in
{
  home.packages = with pkgs; [

    # Terminal
    asciiquarium
    cmatrix
    lavat
    microfetch
    pipes
    tty-clock
    unimatrix
    inputs.areofyl-fetch.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Files
    (nemo-with-extensions.override {
      extensions = with pkgs; [ nemo-seahorse ];
    })
    udiskie
    xarchiver
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Browsers
    tor-browser

    # Media
    ffmpeg
    kew
    kid3-qt
    loupe
    picard
    vlc

    # Community
    ayugram-desktop
    discordo
    pear-desktop
    telegram-desktop
    tutanota-desktop
    (inputs.riff.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs (old: {
      installPhase =
        builtins.replaceStrings
          [ "--add-flags $out/share/riff/package.json" ]
          [ "--add-flags $out/share/riff" ]
          old.installPhase;
    }))

    # Development
    gcc
    gnumake
    mise
    nodejs
    python3
    rustup
    uv
    vscodium

    # Creative
    ardour
    darktable
    gimp3
    inkscape
    kdePackages.kdenlive
    (pkgs.symlinkJoin {
      name = "krita-wayland";
      paths = [ pkgs.krita ];
      nativeBuildInputs = [ pkgs.makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/krita \
          --set-default QT_QPA_PLATFORM wayland
      '';
    })
    lmms-full

    # Productivity
    libreoffice
    obsidian

    # Games
    lutris
    wine
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Tools
    android-tools
    duf
    dust
    entr
    fd
    ghgrab
    pastel
    ripgrep
    sd
    sops
    tealdeer
    unzip
    usbutils
    wget
    xh

    # Utilities
    _7zz-rar
    bc
    brightnessctl
    cacert
    ddcutil
    glib
    gpu-screen-recorder
    grim
    hyprpicker
    imagemagick
    jq
    kdePackages.qt6ct
    mpvpaper
    nixfmt-tree
    pciutils
    poppler-utils
    resvg
    slurp
    sshfs
    system-config-printer
    translate-shell
    wl-clipboard
    wl-screenrec
    xwayland-satellite
    yt-dlp
    zbar
    zenity

    # Plugins
    helm
    lsp-plugins
    sfizz
    surge-xt
    x42-plugins
    zynaddsubfx

    # Other
    keepassxc
    nicotine-plus
    smassh
  ];

  nixpkgs.overlays = [
    (final: prev: {
      lmms = prev.lmms.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          rm -rf $out/share/lmms/themes/default
          cp -r ${lmmx3}/LMMX3 $out/share/lmms/themes/default
        '';
      });
    })
  ];

  home.file."Projects/lmms/samples/soundfonts".source = "${soundfonts}/share/soundfonts";
}
