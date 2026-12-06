{ config, lib, pkgs, ... }:

# 把本机的 Nix 构建分发到局域网内的远程构建机（nix-lxc-temp, 192.168.10.214）。
# 凭据：/etc/nix/remote-build-key（只有本机 root 可读，不能放进 nix store）。
{
  nix.distributedBuilds = true;

  nix.buildMachines = [
    {
      hostName = "192.168.10.214";
      protocol = "ssh-ng";
      sshUser = "root";
      sshKey = "/etc/nix/remote-build-key";
      system = "x86_64-linux";
      maxJobs = 2;
      speedFactor = 1;
      # 该机是 LXC 容器，没有 /dev/kvm，不能跑 kvm/nixos-test 类构建
      supportedFeatures = [ "benchmark" "big-parallel" ];
    }
  ];

  # 关键：让 nix 真正读取 /etc/nix/machines。nix.distributedBuilds 只负责生成该文件，
  # 不会把 builders 指向它；缺这一行 nix 完全不会用到远程机。
  nix.settings.builders = "@/etc/nix/machines";

  # 远程机优先从 substituter 取现成路径，减少重复编译
  nix.settings.builders-use-substitutes = true;

  # 本机仍保留部分本地构建能力，远程机不可用时不至于完全无法重建系统
  nix.settings.max-jobs = lib.mkDefault 2;
}
