# Changelog

## 2.7.2

- 首次发布：薄封装官方镜像 `easytier/easytier:v2.7.2`（EasyTier 核心 2.7.2）。
- `init: false`（Home Assistant Base + s6）；`env_vars` 从 `/data/options.json` 解析。
- `/config/easytier/machine_id` 持久化机器身份；声明 `NET_RAW` capability。
- 配置项 `env_vars` 与 [ha-china/hassio-addons](https://github.com/ha-china/hassio-addons) 中 EasyTier 应用兼容，便于迁移。
- 支持 `aarch64`、`amd64`；`host_network`、`NET_ADMIN`、`/dev/net/tun`、挂载应用配置目录。