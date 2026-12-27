{ pkgs, lib, inputs, config, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    curl
    neovim
    wl-clipboard
    gitleaks
    firefox
    python3
    yazi
    nautilus
    pavucontrol
    zsh
    rofi
    quickshell
    stylua
    isort
    rustfmt
    btop
    prettierd
    librewolf
    hyprpaper
    inputs.rose-pine-hyprcursor.packages.${pkgs.system}.default
    pywal
    bluez
    bluez-tools
    pamixer
    wget
    gh
    kitty
    ripgrep
    nil
    nixpkgs-fmt
	  nodejs
    gcc
   ];


  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Stockholm";


  programs.hyprland.enable = true;
  services.upower.enable = true;
  programs.zsh.enable = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];


  #Audio

  services.pulseaudio.enable = false; # Use Pipewire, the modern sound subsystem
  hardware.enableRedistributableFirmware = true;
  security.rtkit.enable = true; # Enable RealtimeKit for audio purposes

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # Uncomment the following line if you want to use JACK applications
    # jack.enable = true;
  };


  #Bluetooth

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

}
