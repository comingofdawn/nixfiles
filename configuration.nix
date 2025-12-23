# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  # boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.devices = [ "nodev" ];
  boot.loader.grub.efiSupport = true;
  boot.loader.efi.efiSysMountPoint = "/boot";
  boot.kernel.sysctl = {
    "kernel.sched_rt_runtime_us" = "-1";
  };

  networking.hostName = "nixos"; # Define your hostname.
  networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Automatic Updating
  system.autoUpgrade.enable = true;
  system.autoUpgrade.dates = "weekly";

  # Automatic Cleanup
  nix.gc.automatic = true;
  nix.gc.dates = "daily";
  nix.gc.options = "--delete-older-than 10d";
  nix.settings.auto-optimise-store = true;

  # Enable networking
  # networking.networkmanager.enable = true;
  networking.wireless.networks = {
    "The Big House" = {
      pskRaw = "9dcb51cde5ed4fc519ec259ad07c37040be72e0edaac3b60867ee88630d15498";
    };
  };

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Display Manager
  services.greetd = {
    enable = true;
    settings = {
      initial_session = {
        user = "dawn";
	command = "${pkgs.hyprland}/bin/Hyprland";
      };
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet";
      };
    };
  };

  # Display Manager Autologin
  # services.displayManager = {  
  #  autoLogin.enable = true;
  #  autoLogin.user = "dawn";
  # };

  # Make Hyprland the Default Session
  # services.displayManager.defaultSession = "hyprland";

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  #Nord VPN
  services.nordvpn.enable = true;
  #Adding user to NordVPN group
  services.nordvpn.users = [ "dawn" ];

  #NVIDIA Drivers
  # Enable OpenGL
  hardware.graphics = {
    enable = true;
  };

  # Load Nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {

    # Nvidia power management. Enable if there are graphical issues after sleep
    powerManagement.enable = true;

    # Use the Nvidia Open Source Kernel Module.
    open = true;

    # Enable the Nvidia settings menu
    nvidiaSettings = true;

    # Modesettings
    modesetting.enable = true;
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.dawn = {
    isNormalUser = true;
    description = "Dawn";
    extraGroups = [ "networkmanager" "wheel" "nordvpn" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Enable Programs
  programs.firefox.enable = true;
  programs.steam = {
    enable = true;
  };

  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  # Flatpak
  services.flatpak.enable = true;
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  xdg.portal.wlr.enable = true;

  # VR Support
  services.udev.extraRules = ''
    # Valve Index USB Devices
    SUBSYSTEM=="usb", ATTR{idVendor}=="28de",GROUP="audio", MODE="0666"
  '';

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Allow Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # allow NUR
  nixpkgs.config.packageOverrides = pkgs: {
    nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/main.tar.gz") {
      inherit pkgs;
    };
  };

  # Avahi
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true;
      userServices = true;
    };
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim
    wget
    chromium
    rofi
    haskellPackages.greenclip
    pkgs.kitty
    gamemode
    wine
    gnome-disk-utility
    pkgs.hyprshot
    pkgs.hyprland-protocols
    nwg-look
    hyprpaper
    material-icons
    neofetch
    fastfetch
    hyfetch
    unzip
    eog
    pavucontrol
    git
    prismlauncher
    mpv
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-monochrome-emoji
    noto-fonts-color-emoji
    openjdk
    jre21_minimal
    jre17_minimal
    jre11_minimal
    audacity
    jq
    openvpn
    obs-studio
    gh
    dconf
    dconf-editor
    ocs-url
    tree
    hyprsunset
    unityhub
    opencomposite
    xrizer
    monado-vulkan-layers
    glib
    gsettings-desktop-schemas
    psmisc
    libnotify
    mako
    hyprlock
    hypridle
    xfce.thunar
    ffmpegthumbnailer
    xfce.tumbler
    mangohud
    foot
    grim
    slurp
    swaybg
    sassc
    gtk-engine-murrine
    gnome-themes-extra
    alacritty
    fuzzel
    xwayland-satellite
    niri
    wayland
    wayland-protocols
    wlroots
    wmenu
    blueberry
    wayland-utils
    wl-clipboard
    wlr-randr
    uxplay
    hyprpicker
    gnumake
    waybar
    material-cursors
    fuchsia-cursor
    sddm-sugar-dark
    wlgreet
    usbutils
    pulseaudio
    nemo-with-extensions
    homer
];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 7000 7001 7100 ];
  networking.firewall.allowedUDPPorts = [ 5353 6000 6001 7011 ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}
