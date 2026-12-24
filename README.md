# hassio-addons

Herbert Gao 私人维护的 **Home Assistant 应用仓库**（非官方、未上架应用商店）。

维护原则与 [synology-packages](https://github.com/HerbertGao/synology-packages) 一致：**薄封装官方上游**，版本可追溯，不把个人密钥或 HA 实例配置写进 Git。

## 添加此仓库到 Home Assistant

1. 打开 Home Assistant → **设置** → **应用** → **应用商店**
2. 右上角 **⋮** → **仓库**
3. 填入仓库地址并添加：

   ```text
   https://github.com/HerbertGao/hassio-addons
   ```

4. 刷新后可在商店中看到本仓库中的应用。

一键添加（需已配置 My Home Assistant）：

[![添加仓库到 Home Assistant](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2FHerbertGao%2Fhassio-addons)

> **说明**：本任务**不会**代你向 HA 添加仓库或安装应用；请在审阅合并 PR 后自行操作。

## 当前应用

| 应用 | 目录 | 上游 | 说明 |
|------|------|------|------|
| EasyTier **2.7.2** | [`easytier/`](easytier/) | `easytier/easytier:v2.7.2` | 组网；`env_vars` 配置，兼容 ha-china EasyTier 迁移 |

### 已核实的官方镜像（Docker Hub）

标签 **`easytier/easytier:v2.7.2`**（查询时间：2025-12-24）为多架构镜像，其中包括：

| Docker Hub `architecture` | Home Assistant `arch` | 状态 |
|---------------------------|----------------------|------|
| `amd64` | `amd64` | active |
| `arm64` | `aarch64` | active |

同标签另含 `arm/v6`、`arm/v7`、`ppc64le`、`riscv64` 等架构；本仓库应用 `config.yaml` 仅声明 **aarch64** 与 **amd64**。

构建方式：安装时在 HA 主机上从 `easytier/Dockerfile` 构建，**从该官方镜像复制二进制**到 Home Assistant Base 镜像，不重编译 EasyTier 源码。

## 从 ha-china 源（hassio-addons）迁到本仓库

若你正在使用 ha-china 的 **EasyTier**（例如 slug `87f90470_easytier`，应用版本 v2.6.1）：

1. **导出配置**：在旧应用 UI 中保存全部 `env_vars`（网络名、地址、对端等）；敏感项仅保存在 HA 或你的密码库中。
2. **添加本仓库**（见上文），安装 **EasyTier 2.7.2**。
3. **粘贴 `env_vars`** 到新应用并启动验证。
4. 确认无误后卸载旧应用；可选移除 ha-china 仓库。

新实例的 slug 会包含新仓库哈希，**不会**自动沿用旧实例的配置文件路径；以 UI 中导出的 `env_vars` 为准。

细节见 [easytier/README.md](easytier/README.md)。

## 仓库结构

```text
repository.yaml    # Supervisor 识别的仓库元数据
easytier/          # EasyTier 应用定义
```

## 许可证

应用封装与文档以本仓库为准；EasyTier 上游遵循其自身许可证（见 [EasyTier/EasyTier](https://github.com/EasyTier/EasyTier)）。