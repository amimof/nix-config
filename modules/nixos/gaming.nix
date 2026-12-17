{ pkgs, ... }:
{

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    lutris
    protonup-qt
  ];
}
