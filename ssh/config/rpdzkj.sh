#!/bin/bash

# 默认参数；GUI 的非空字段仅在临时副本中覆盖这些变量。
user="rpdzkj"
password="sendi4008303030"
ip="192.168.73.200"
port=""

# 独立运行时，第一个参数覆盖默认 IP；不传参数则沿用默认值。
if [ "$#" -gt 0 ]; then
    ip="$1"
fi

# 空端口沿用 OpenSSH 配置；所有 SSH 调用共用相同的连接参数。
ssh_connect() {
    if [ -n "$port" ]; then
        sshpass -p "$password" ssh -p "$port" "$user@$ip" "$@"
    else
        sshpass -p "$password" ssh "$user@$ip" "$@"
    fi
}

# 先同步远端时间，再进入交互连接。
date_str=$(date "+%Y-%m-%d %H:%M:%S")
set_time="sudo date -s \"$date_str\" & sudo hwclock --systohc"
ssh_connect "$set_time" && date

ssh_connect
