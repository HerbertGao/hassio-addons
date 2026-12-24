# EasyTier（Home Assistant 应用）

私人维护的 [EasyTier](https://github.com/EasyTier/EasyTier) 组网应用，思路与 [HerbertGao/synology-packages](https://github.com/HerbertGao/synology-packages) 相同：**不自造轮子**，仅在官方上游之上做 Home Assistant Supervisor 所需的最薄封装。

- **上游镜像**：`easytier/easytier:v2.7.2`（Docker Hub 多架构清单）
- **应用版本**：`2.7.2`（与上游标签一致）

## 配置方式

与 ha-china 源中的 EasyTier 相同：在应用「配置」里使用 **`env_vars`** 数组，每项包含 `name`、`value`、`type`（`string` / `boolean` / `integer`）。启动时写入容器环境变量，由 `easytier-core` 读取。

常用变量示例（**请勿把真实密钥提交到 Git**）：

| name | 说明 | 示例 value |
|------|------|------------|
| `ET_NETWORK_NAME` | 网络名称 | `my-mesh` |
| `ET_NETWORK_SECRET` | 网络密钥 | `请自行填写` |
| `ET_IPV4` | 本节点 IPv4 | `10.144.144.2/24` |
| `ET_PEERS` | 初始对端 | `tcp://peer.example:11010` |
| `ET_HOSTNAME` | 主机名 | `home-assistant` |

完整变量见 [EasyTier 官方配置说明](https://easytier.cn/guide/network/configurations.html)。

可选：在挂载的 `/config` 下放置 `easytier.toml`，并设置 `ET_CONFIG_FILE` 指向该文件。

## 持久化

- 应用配置目录（`/config`）下会维护 `easytier/machine_id`：若未在 `env_vars` 中设置 `ET_MACHINE_ID`，首次启动会生成 UUID 并写入该文件，重建容器后身份保持不变。
- 可将 `ET_CONFIG_FILE` 指向 `/config/easytier/easytier.toml` 以使用文件配置（需自行创建，勿提交密钥到 Git）。

## 权限与网络

- `host_network: true`
- `privileged: NET_ADMIN`、`NET_RAW`（Supervisor 新版默认不再隐式授予 `NET_RAW`）
- 设备：`/dev/net/tun`
- 默认 **不** 随 Home Assistant 开机自动启动（`boot: manual`），与 ha-china 版本一致

## 从 ha-china 源迁移

当前若已安装 `87f90470_easytier`（ha-china 源，应用版本 v2.6.1），换到本仓库时请注意：

1. **先记录配置**：在 **设置 → 应用 → EasyTier → 配置** 中复制全部 `env_vars`（或先做 Home Assistant **备份**；应用数据在 Supervisor 管理的卷中，新安装的 slug 会带新的仓库哈希前缀，**不会**自动继承旧实例的 JSON 配置）。
2. **添加本仓库**（见根目录 README），安装本源的 **EasyTier 2.7.2**。
3. 将 `env_vars` 逐项粘回新应用配置并保存。
4. 确认启动正常后，可停止并卸载 ha-china 源的旧 EasyTier，并视需要移除 ha-china 仓库。

仓库中 **不包含** 任何个人网络密钥、token 或订阅地址。

## 构建说明

安装时由 Supervisor 在设备上根据 `Dockerfile` 构建：从 `easytier/easytier:v2.7.2` 复制 `easytier-core` / `easytier-cli` 到 Home Assistant Base 镜像，并运行 `rootfs` 中的 s6 启动脚本。