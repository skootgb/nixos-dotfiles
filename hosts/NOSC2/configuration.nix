{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../common.nix
    ];


  users.users.skoot = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "wheel" "vboxusers" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  #Programs

    virtualisation.virtualbox.host.enable = true;

  environment.systemPackages = with pkgs; [
    vesktop 
    brightnessctl
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    roboto-mono 
  ];
  
  system.stateVersion = "26.05";
}
