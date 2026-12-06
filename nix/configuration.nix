# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, lib, pkgs, options, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./../home/modules/default.nix
  ];

  # 允许非自由软件
  nixpkgs.config.allowUnfree = true;
  # minio-client 上游已弃用并被标为 insecure（26.11 起需要显式允许）
  nixpkgs.config.permittedInsecurePackages = [ "minio-client-2025-08-13T08-35-41Z" ];

  # 系统基础设置
  time.timeZone = "Asia/Shanghai";
  i18n.defaultLocale = "zh_CN.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "zh_CN.UTF-8";
    LC_IDENTIFICATION = "zh_CN.UTF-8";
    LC_MEASUREMENT = "zh_CN.UTF-8";
    LC_MONETARY = "zh_CN.UTF-8";
    LC_NAME = "zh_CN.UTF-8";
    LC_NUMERIC = "zh_CN.UTF-8";
    LC_PAPER = "zh_CN.UTF-8";
    LC_TELEPHONE = "zh_CN.UTF-8";
    LC_TIME = "zh_CN.UTF-8";
  };

  # 打印服务
  services.printing.enable = true;

  # 软件包（用户级已移到 home-manager）
  environment.systemPackages = with pkgs; [
    starship
    zsh-syntax-highlighting
    zsh-autosuggestions
    # wpsoffice-cn
    # wechat
    v2ray
    deskflow
    clash-meta
    wqy_zenhei
    zerotierone
    syncthing
  ];


  nix.settings.max-jobs = 2;  # 限制同时构建的任务数
  nix.settings.cores = 2;      # 限制每个任务内部的并行度

  programs.firefox.enable = true;

  system.stateVersion = "26.05";
}
