{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../common.nix
    ];

  networking.hostName = "NOSC"; # Define your hostname.

  users.users.skoot = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  #Programs

      environment.systemPackages = with pkgs; [

      ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    roboto-mono 
  ];
  
  system.stateVersion = "26.05";
}
