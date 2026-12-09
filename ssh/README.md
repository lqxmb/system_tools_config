# SSH 脚本参数

`config/ssh.json` 保存连接记录，`config/` 下的四个连接脚本保存各自默认参数。GUI 的非空用户、IP、密码和 port 字段会覆盖脚本参数；空字段沿用脚本默认值。覆盖只写入权限为 `0600` 的临时副本，不修改这里的脚本。

| 脚本 | 参数变量 | 默认端口 | 连接前操作 |
|---|---|---|---|
| `rpdzkj.sh` | `user`、`password`、`ip`、`port` | 空，沿用 OpenSSH 配置 | 同步远端系统和硬件时钟 |
| `sdznkj.sh` | `user`、`password`、`ip`、`port` | 空，沿用 OpenSSH 配置 | 同步远端系统和硬件时钟 |
| `sendi.sh` | `user`、`password`、`ip`、`port` | 空，沿用 OpenSSH 配置 | 无 |
| `vpn_sdznkj.exp` | `user`、`password`、`host`、`port` | `10022` | 等待密码提示后进入交互模式 |

变量保持独立的单行定义，Bash 使用 `变量=值`，Expect 使用 `set 变量 值`。用户名、密码和默认 IP 保留在脚本中。Bash 的 `port=""` 不传 SSH 的 `-p`；非空时，时间同步和交互连接均使用该端口及相同的用户、IP、密码。密码和目标地址按单个参数传递，支持空格、引号、美元符号等字符。

独立运行示例（路径相对于本目录）：

```bash
bash config/sendi.sh                 # 使用脚本的默认 IP
bash config/rpdzkj.sh 192.0.2.10     # 第一个参数覆盖默认 IP
expect config/vpn_sdznkj.exp 192.0.2.10
```

Bash 的 IP 参数可省略；Expect 必须传入一个主机地址，保留 15 秒连接等待、主机密钥处理及退出状态传递。脚本没有新增其他命令行参数。需要临时修改用户、密码或端口时，可在 GUI 连接窗口填写对应字段。

这些脚本需要 `ssh`，Bash 脚本另需 `sshpass`，Expect 脚本另需 `expect`。脚本中的默认密码为明文，配置和脚本应按本机敏感文件妥善保管。
