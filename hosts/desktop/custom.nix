{ lib, ... }:

{
  # 每个子卷用 mkForce 写完整 options（含 subvol），覆盖 hardware-configuration.nix 里的定义
  fileSystems."/".options = lib.mkForce [
    "subvol=@"
    "compress=zstd"
    "noatime"
    "discard=async"
  ];

  fileSystems."/home".options = lib.mkForce [
    "subvol=@home"
    "compress=zstd"
    "noatime"
    "discard=async"
  ];

  fileSystems."/nix".options = lib.mkForce [
    "subvol=@nix"
    "compress=zstd"
    "noatime"
    "discard=async"
  ];

  fileSystems."/root".options = lib.mkForce [
    "subvol=@root"
    "compress=zstd"
    "noatime"
    "discard=async"
  ];

  fileSystems."/srv".options = lib.mkForce [
    "subvol=@srv"
    "compress=zstd"
    "noatime"
    "discard=async"
  ];

  fileSystems."/var/cache".options = lib.mkForce [
    "subvol=@cache"
    "noatime"
    "discard=async"
  ];

  fileSystems."/var/log".options = lib.mkForce [
    "subvol=@log"
    "noatime"
    "discard=async"
  ];

  fileSystems."/tmp".options = lib.mkForce [
    "subvol=@tmp"
    "noatime"
    "discard=async"
  ];
}
