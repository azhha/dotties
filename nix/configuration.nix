{lib, config, inputs, pkgs, ...}:
{
	programs.mango.enable = true;
	services.tuned.enable = true;
	services.flatpak.enable = true;
	programs.umbriel.enable = true;


	#programs.umbriel.portalPackage.enable = true;

	xdg.portal =
	{
		enable = true;
		extraPortals = 
		[
			inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
			pkgs.xdg-desktop-portal-umbriel
		];
		config.common.default = ["umbriel"];
	};
	security.polkit.enable = true;
		
	services.gvfs.enable = true;
	services.displayManager.noctalia-greeter.enable = true;
		
	nixpkgs.config.allowUnfree = true; 
	environment.systemPackages = with pkgs; [
	    wget git curl
	    foot fish  starship fastfetch btop micro
	    adw-gtk3 papirus-icon-theme papirus-folders
	    wl-clipboard cliphist pkgs.haruna
 		pkgs.home-manager pkgs.firefox pkgs.foot pkgs.mesa
 		pkgs.intel-media-driver pkgs.nwg-look pkgs.unzip pkgs.gvfs
 		pkgs.meson pkgs.ninja pkgs.flatpak winetricks
 		wineWow64Packages.waylandFull pkgs.tuned pkgs.vkbasalt
		pkgs.steam pkgs.protonplus pkgs.gcc pkgs.raylib pkgs.raygui
		pkgs.gamemode pkgs.cpufrequtils
	 ]; 

	 networking.networkmanager.enable = true;

	 time.timeZone = "Europe/Minsk";

	 i18n.defaultLocale = "en_US.UTF-8";

	 services.xserver.xkb = {
	   layout = "us";
	   variant = "";
	 };
	system.stateVersion = "26.11";

	fileSystems."/run/media/2TB" =
	{
		device = "/dev/disk/by-uuid/A4E89A07E899D83E";
		fsType = "ntfs3";
		options =
		[
			"defaults" "users" "nofail" "exec" "x-gvfs-show"
		];
	};

	fileSystems."/run/media/LinHDD" =
	{
		device = "/dev/disk/by-uuid/ffe9db36-a6f1-4797-866e-79ad938c3531";
		fsType = "ext4";
		options =
		[
			"defaults" "users" "nofail" "exec" "x-gvfs-show"
		];
	};

	users.users."ratty" = {
	  isNormalUser = true;
	  description = "ratty";
	  extraGroups = [ "networkmanager" "wheel" ];
	  packages = with pkgs; [];
	};
	
	fonts.packages = with pkgs; [
	    nerd-fonts.jetbrains-mono
	    nerd-fonts.caskaydia-cove
	    material-symbols
	    rubik
	    noto-fonts
	    noto-fonts-cjk-sans
	    noto-fonts-color-emoji
	 ]; 
	

	boot.loader.systemd-boot.enable = true;
	boot.loader.efi.canTouchEfiVariables = true;

	# Use latest kernel.
	boot.kernelPackages = pkgs.linuxPackages_latest;

	networking.hostName = "nixos"; # Define your hostname.

	imports =
	[
		./hardware-configuration.nix
 	];
 	hardware.graphics =
 	{
 		enable = true;
 	};
 	services.xserver.videoDrivers = ["intel"];
}
