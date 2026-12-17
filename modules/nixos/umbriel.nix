{
  lib,
  pkgs,
	inputs,
  ...
}:
{
  # You can import other NixOS modules here
  imports = [
		inputs.umbriel.nixosModules.default
  ];

	#  # Configure keymap in X11
	#  services.xserver.xkb = {
	#    layout = "se";
	#    variant = "";
	#  };
	#
  programs.umbriel.enable = true;
	#  services.pipewire = {
	# 	enable = true;
	# 	wireplumber.enable = true;
	# };
	#
	#  xdg.portal = {
	#    enable = true;
	#    extraPortals = [
	#      pkgs.xdg-desktop-portal-gnome   # screencast, screenshot, file chooser fallback
	#      pkgs.xdg-desktop-portal-gtk     # file chooser, notifications, "Access"
	#    ];
	#    configPackages = [ pkgs.niri ];   # installs niri-portals.conf
	#  };
	#
	#  services.gnome.gnome-keyring.enable = true;  # Secret portal
	#  security.polkit.enable = true;


	dotfiles.links.".config/umbriel" = "/umbriel/dot-config/umbriel";
}
