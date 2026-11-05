# system_tools 参数包

此目录是 `system_tools/` 内的独立 Git 仓库，保存工具运行参数与用户数据。程序按自身位置从此目录读取和保存数据。

## 数据位置

| 参数包内的真实文件 | 使用方 |
|---|---|
| `ros_env/config/` | ROS 环境 GUI、Bash 环境加载器 |
| `ros_master/config/` | ROS Master 切换工具 |
| `ssh/config/` | SSH GUI、SSH 连接脚本、SFTP 与主机密钥处理 |
| `codex/codex_计划.md` | 直接编辑或在提问管理器中选择此文件 |

GUI 保存的修改会直接出现在本参数仓库中。移动 `system_tools/` 时需要一并保留此目录。

## 固定位置

默认路径为 `system_tools/tools_params/`。程序从代码位置计算参数路径，不依赖启动时的当前目录。ROS 环境仍支持通过 `ROS1_ENV_CSV_FILE` 和 `ROS1_ENV_CONFIG_FILE` 指定单个配置文件。

## Git 使用

在本目录查看数据变更并提交：

```bash
git status
git add ros_env/config ros_master/config ssh/config codex/codex_计划.md
git commit -m "更新工具参数"
```

本仓库当前仅初始化本地 `main` 分支，未配置远程仓库，也不会自动提交或推送。后续设置私有远程地址后，可在此目录按需推送。SSH 连接脚本按原样保存，请将未来远程仓库设为私有。

代码和参数分别提交；配置文件的日常变更在本参数仓库提交。
