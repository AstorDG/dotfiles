# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, luciole, ... }:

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

	# Pin Realtek RTL8852CE firmware to 20261019 (20261124 breaks this card)
	hardware.firmware = [
		(lib.hiPrio (pkgs.runCommand "rtw8852c-fw-20261019" {
	    	src = pkgs.fetchurl {
	        url = "https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/rtw89/rtw8852c_fw-2.bin?h=20261019";
	        hash = "sha256-kW6H0UcLzlQAcS9T1BmuaKD0TYWGcMV+EY1PCx2JxbQ=";
		    };
		} ''
			mkdir -p $out/lib/firmware/rtw89
			cp $src $out/lib/firmware/rtw89/rtw8852c_fw-2.bin
			''))
  		];

	## Programs to enable
	programs.hyprland = {
	    enable = true;
	    xwayland.enable = true;
  		};
    programs.noctalia = {
	    enable = true;
	    recommendedServices.enable = true;
		};

	programs.fish.enable = true;
	programs.steam.enable = true;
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

	services.gnome.gnome-keyring.enable = true;
	security.pam.services.login.enableGnomeKeyring = true;


	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users."winston" = {
		isNormalUser = true;
		description = "winston";
		extraGroups = [ "networkmanager" "wheel" ];
		shell = pkgs.fish;
		};

	# Allow unfree packages
	nixpkgs.config.allowUnfree = true;

	# List packages installed in system profile. To search, run:
	# $ nix search wget
	environment.systemPackages = with pkgs; [
		## Cli packages
		wget
		git
		jujutsu
		lsd
		stow
		starship
		fish
		neovim
		btop

		## Gui Packages
		zed-editor-fhs
		ghostty
		opencode-desktop
		obsidian
		firefox

		## Programming Packages
		zig
		opencode
		nixd

		## Cursor
		catppuccin-cursors.latteRed
		];

	## Font packages
	fonts.packages = with pkgs; [
		nerd-fonts.monoid
		miracode
		fixedsys-excelsior
		nerd-fonts.monaspace
		];

	environment.variables.EDITOR = "zed";
	system.stateVersion = "26.05";
	}
