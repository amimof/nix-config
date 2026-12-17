{
	inputs,
  pkgs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
    ./default.nix
    ../../modules/nixos/niri.nix
    ../../modules/nixos/zen.nix
    ../../modules/nixos/noctalia.nix
    ../../modules/nixos/bat.nix
    ../../modules/nixos/dolphin.nix
    ../../modules/nixos/environment.d.nix
    ../../modules/nixos/zsh.nix
    ../../modules/nixos/kitty.nix
    ../../modules/nixos/starship.nix
    ../../modules/nixos/neovim.nix
    ../../modules/nixos/git.nix
    ../../modules/nixos/gtk.nix
		../../modules/nixos/umbriel.nix
    ../../modules/nixos/virtualisation.nix
    ../../modules/nixos/gaming.nix
    ../../modules/nixos/ollama.nix
		../../modules/nixos/agents.nix
		../../modules/nixos/devops.nix
  ];

	swapDevices = [{
		device = "/var/lib/swapfile";
		size = 1024 * 16;
	}];

	systemd.sleep.settings.Sleep = {
		HibernateDelaySec = "1h";
	};

	qt.enable = true;

  fonts.packages = with pkgs; [
		nerd-fonts.fira-code
		nerd-fonts.ubuntu
    nerd-fonts.symbols-only
  ];

	services.logind.settings.Login = {
		HandleLidSwitch = "suspend";
		HandleLidSwitchExternalPower = "ignore";
		HandleLidSwitchDocked = "ignore";
		LidSwitchIgnoreInhibited = "yes";
		HandlePowerKey = "suspend";
	};


	# Prevent accidental wakeup by touchpad when lid is closed
	services.udev.extraRules = ''
		ACTION=="add", SUBSYSTEM=="i2c", KERNEL=="i2c-PIXA3854:00", ATTR{power/wakeup}="disabled"
	'';

	services.fprintd.enable = true;
  security.pam.services.sudo.fprintAuth = true;
	security.pam.services.login.fprintAuth = false;

  environment.systemPackages = with pkgs; [

		gnumake

    eza
    fzf
		ripgrep
		btop
		rbw
		pinentry-qt

		ddcutil
		brightnessctl

		libreoffice
		drawio
    slack
		seahorse

  ];

}
