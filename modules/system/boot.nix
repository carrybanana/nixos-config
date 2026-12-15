{ pkgs, ... }:

{
  # 引导加载器配置
  boot = {
    loader = {
      grub = {
        enable = true;
        device = "nodev";
        efiSupport = true;
        useOSProber = true;
      };
      efi = {
        canTouchEfiVariables = true; # 允许修改EFI变量，支持UEFI引导
        efiSysMountPoint = "/boot";
      };
    };
  };

  # ============ 内核选择，每次只取消注释其中一行 ============

  boot.kernelPackages = pkgs.linuxPackages_latest; # 主线新版内核

  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_zen;         		# Zen调优内核，均衡桌面游戏

  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_xanmod;       	# Xanmod，跟随nixpkgs，补丁更多

  # boot.kernelPackages = pkgs.linuxKernel.packages.linux_xanmod_latest; 	# Xanmod 上游滚动最新，激进风险大
}
