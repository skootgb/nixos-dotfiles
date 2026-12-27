  { config, pkgs, ... }:
 
  {
      home.username = "skoot";
      home.homeDirectory = "/home/skoot";
      programs.home-manager.enable = true;
      programs.git.enable = true;
      programs.git.settings.user.name = "skootgb";
      programs.git.settings.user.email = "282325556+skootgb@users.noreply.github.com";
      programs.git.settings.credential."https://github.com".helper = "!gh auth git-credential";
      home.stateVersion = "25.05";
     
      xdg.configFile = {
      "kitty".source = ./dotfiles/kitty;
      "quickshell".source = ./dotfiles/quickshell;
      "nvim".source = ./dotfiles/nvim;
      "hypr".source = ./dotfiles/hypr;
    };


      programs.bash = {
	  enable = true;
	  shellAliases = {
	      hypr = "start-hyprland";
	      rebuild = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#NOSC2";
        update = "git -C ~/nixos-dotfiles pull --ff-only origin main || return 1";
	  };	  
      };

      home.sessionVariables = {
        EDITOR = "nvim";
        BROWSER = "librewolf";
      };

      home.packages = with pkgs; [

      ];	
  }
