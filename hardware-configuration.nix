# Этот файл должен быть сгенерирован на целевой машине командой:
#   nixos-generate-config --root /mnt
#
# Он содержит UUID ваших разделов NVMe и точки монтирования.
# Ниже — шаблон. Замените UUID и устройства на реальные после генерации.

{ config, lib, pkgs, ... }:

{
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/ЗАМЕНИТЬ_НА_UUID_КОРНЯ_НVME";
    fsType = "btrfs";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/ЗАМЕНИТЬ_НА_UUID_EFI_НVME";
    fsType = "vfat";
  };

  swapDevices = [ ];

  # Размещено в /home/metro/nixos, скопируйте в /mnt/etc/nixos/ перед nixos-install
}
