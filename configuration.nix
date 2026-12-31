{ config, pkgs, lib, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.cleanTmpDir = true;

  # Загрузчик UEFI (только NVMe, остальные диски не трогаем)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Сеть и Wi-Fi (NetworkManager)
  networking.hostName = "nixos-pc";
  networking.networkmanager.enable = true;

  # Bluetooth
  bluetooth.enable = true;
  bluetooth.blueZ = pkgs.bluezPackages.full;
  bluetooth.powerOn = true;

  # Батарея (UPower для отчёта о заряде)
  services.upower.enable = true;

  # Wayland + Hyprland
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ ];
  services.xserver.xwayland.enable = true;
  wayland.enable = true;

  programs.hyprland.enable = true;

  # Терминал и браузер
  programs.kitty.enable = true;
  environment.systemPackages = with pkgs; [ firefox ];

  # Локаль и время
  i18n.defaultLocale = "ru_RU.UTF-8";
  console.keyMap = "ru";
  console.useXkbConfig = true;
  time.timeZone = "Europe/Moscow";
  time.ntp.enable = true;

  # Пользователь metro с fish
  users.users.metro = {
    isNormalUser = true;
    description = "Metro";
    extraGroups = [ "wheel" "networkmanager" "video" ];
    shell = pkgs.fish;
  };
  users.defaultUserShell = pkgs.fish;

  programs.bash.enableCompletion = true;

  system.stateVersion = "24.11";
}
