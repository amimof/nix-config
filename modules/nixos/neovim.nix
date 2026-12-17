{ pkgs, ... }:
{
  programs.neovim.enable = true;

  dotfiles.checkoutPath = "/home/amir/Projects/github.com/amimof/dotfiles";

	dotfiles.links.".config/nvim" = {
    source =  "/nvim/dot-config/nvim";
    mutable = true;
  };

  environment.systemPackages = with pkgs; [
		tree-sitter
	];
}
