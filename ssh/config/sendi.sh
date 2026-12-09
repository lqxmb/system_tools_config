#!/bin/bash

# 默认参数；GUI 的非空字段仅在临时副本中覆盖这些变量。
user="sendi"
password="Sendi@123"
ip="192.168.73.111"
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

ssh_connect
