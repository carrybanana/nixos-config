{
  config,
  pkgs,
  lib,
  ...
}:

{
  # 1. 启用并配置 Mihomo 服务
  services.mihomo = {
    enable = true;
    tunMode = true; # 授予 TUN 所需的系统权限

    # 可选：启用 Web 面板，通过 http://127.0.0.1:9090/ui 访问
    webui = pkgs.metacubexd;

    configFile = ./config.yaml;
  };

  # V2RayA代理服务
  # services.v2raya.enable = true;
  # 可选：防火墙开放V2RayA端口（如1080）
  # networking.firewall.allowedTCPPorts = [ 1080 ];
}
