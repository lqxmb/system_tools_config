#!/bin/bash
user="sendi"
# hostname="sendi"
# ip=$(getent hosts $hostname | awk '{ print $1 }')

# 从命令行参数获取IP地址，如果没有提供则使用默认值
if [ $# -gt 0 ]; then
    ip=$1
else
    ip="192.168.73.111"
fi

password="Sendi@123"
sshpass -p $password ssh $user@$ip