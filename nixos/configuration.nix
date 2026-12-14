# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, zen-browser, luciole, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
      luciole.nixosModules.default
    ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
  # Configure network proxy if necessary

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  programs.ssh.startAgent = true;

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  programs.steam = {
    enable = true;
  };

  programs.luciole.enable = true;
  xdg.mime.defaultApplications = {
    "inode/directory"   = "dev.noctalia.luciole.desktop";
    "inode/mount-point" = "dev.noctalia.luciole.desktop";
  };

  services.displayManager.noctalia-greeter = {
  enable = true;
  settings = {
    cursor.size = 24;
    keyboard.layout = "us";
  };
  cursorTheme = {
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    };
  };

  programs.fish.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."winston" = {
    isNormalUser = true;
    description = "winston";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.fish;
  };


  programs.zsh = {
    enable = true;
  };

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    wget
    git
    jujutsu
    stow
    fish
    neovim
    zed-editor-fhs
    ghostty
    cava
    starship
    opencode
    opencode-desktop
    lsd
    rofi
    zig
    obsidian
    firefox
    hyprlock
    hyprpaper
    hyprshot
    waybar
    wlogout
   
   zen-browser.packages.${pkgs.system}.default
     
  ];
  fonts.packages = with pkgs; [
  	nerd-fonts.monoid
    	miracode
    	fixedsys-excelsior
  ];

  environment.variables.EDITOR = "zed";

  system.stateVersion = "26.05";

}
