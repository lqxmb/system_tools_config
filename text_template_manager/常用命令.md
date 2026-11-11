# 常用_cmd

## 配置公司vpn
```
vpn1:
36.111.179.226

vpn2:
113.99.140.88 

账号密码:
linxb_l2tp
linxb@123!

网关:
10.0.0.0 
255.0.0.0
10.0.0.1
```

## 编译所有包
```
catkin_make -DCATKIN_WHITELIST_PACKAGES=""
```

## 单独编译一个包
```
catkin_make -DCATKIN_WHITELIST_PACKAGES="hybrid_a_star"
```

## 单独编译多个包
```
catkin_make -DCATKIN_WHITELIST_PACKAGES="point_msgs;ipa_building_msgs"
```

## 查看文件下的所有包名字
```
cd ~/p7_1.7.8.4_ws/src/messages && (for d in */; do echo "${d%/}"; done) | tr '\n' ';' | sed 's/;$//'
```



## 配置路由
```
sudo route add default gw 192.168.75.1 dev wlo1 metric 700
sudo route add -net 192.168.73.0 netmask 255.255.255.0 dev enx000ec658549f metric 200
sudo route add default gw 192.168.75.1 dev wlo1 metric 600
```

## 配置网络
```
alias route_m='sudo ifmetric enx000ec658549f 700 ; route -n'

sudo vim /etc/netplan/01-network-manager-all.yaml
network:
     version: 2
     ethernets:
       enx000ec658549f:
         dhcp4: true
         dhcp4-overrides:
           route-metric: 700
     wifis:
       wlo1:
         dhcp4: true
         dhcp4-overrides:
           route-metric: 600

sudo netplan apply
```

## 配置文件权限
```
修改文件所有者：chown
使用方法：chown 用户名 文件或目录名
修改文件所属组：chgrp
使用方法：chgrp 用户组名 文件或目录名

sudo chown rpdzkj .ros
sudo chgrp rpdzkj .ros -R
```

## 修复挂载错误的分区
```
sudo fdisk -l
sudo ntfsfix /dev/nvme0n1p3
sudo ntfsfix /dev/nvme0n1p4
sudo ntfsfix /dev/nvme0n1p5

sudo ntfsfix /dev/nvme0n1p3
sudo ntfsfix /dev/nvme0n1p4
sudo ntfsfix /dev/nvme0n1p6
```

## 查看磁盘空间
```
df -h
du -h --max-depth=1
```

## 用pip安装第三库时，有时会报错：
```
pip._vendor.urllib3.exceptions.ReadTimeoutError: HTTPSConnectionPool(host='files.pythonhosted.org', port=443): Read timed out.
使用镜像：pip install xxxx -i https://pypi.douban.com/simple 如下：
pip install virtualenv -i https://pypi.douban.com/simple
#这时可以换成国内源：
pip install -i https://pypi.tuna.tsinghua.edu.cn/simple module_name
或
pip install -i https://pypi.douban.com/simple module_name

pip install -i https://pypi.tuna.tsinghua.edu.cn/simple --upgrade numpy==1.12.0

python3 -m pip list
python --version
pip3 show opencv-python
pip show numpy
```

## GitHub：
```
git clone http://192.168.60.133:8899/catering_robot/hardwaresourcecode.git

git pull	 ---下载最新更新的代码
git status       ---查看状态，工作区相对于版本库是否有修改
git add .        ---把指定文件添加到版本库中的暂存区
git commit -m "自动创建保存log目录"
git log      ---获取信息
git push     ---提交到仓库

git commit -m "修改部分配置参数"

git clone http://192.168.60.133:8899/catering_robot/sourcecode_chassis/rk3399-ubuntu-kinetic.git

git branch -a			查看所有分支
git checkout 分支名		切换分支
git status			查看状态，工作区相对于版本库是否有修改
git add .			把指定文件添加到版本库中的暂存区
git commit -m "初始版本"
git push origin 分支名		提交到仓库
```

## beyond compare4 到期解决办法:
```
cd ~/.config/bcompare/
rm -rf BCSessions.xml  BCSessions.xml.bak BCState.xml BCState.xml.bak
```

## 同步时间
```
sudo date -s 03/14/2023 
sudo date -s 14:07:55
sudo hwclock --systohc192.168.73.191
```