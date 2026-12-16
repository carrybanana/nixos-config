{ lib, ... }:

{
  fileSystems."/".options = lib.mkForce [
    "subvol=root"
    "compress=zstd"
    "x-initrd.mount"
    "discard=async"
    "noatime"
    "commit=120"
  ];

  fileSystems."/home".options = lib.mkForce [
    "subvol=home"
    "compress=zstd"
    "discard=async"
    "noatime"
  ];

  fileSystems."/nix".options = lib.mkForce [
    "subvol=nix"
    "noatime"
    "compress=zstd"
    "x-initrd.mount"
    "discard=async"
  ];

  # swap 的 discard 选项也要覆盖整个列表
  swapDevices = lib.mkForce [
    {
      device = "/dev/disk/by-uuid/dbded80d-0887-4c30-a025-a0d847038af5";
      options = [ "discard" ];
    }
  ];
}
