#!/bin/bash

date_str=$(date "+%Y-%m-%d %H:%M:%S")
# echo "sudo date -s \"$date_str\" & sudo hwclock --systohc"
set_time="sudo date -s \"$date_str\" & sudo hwclock --systohc"

user="sdznkj"
# hostname="sdznkj"
# ip=$(getent hosts $hostname | awk '{ print $1 }')

# 从命令行参数获取IP地址，如果没有提供则使用默认值
if [ $# -gt 0 ]; then
    ip=$1
else
    ip="192.168.73.150"
fi

password="sendi4008303030"

sshpass -p $password ssh $user@$ip $set_time && date
sshpass -p $password ssh $user@$ip