# 1.系统固件说明
正点原子开发板固件可选择 Buildroot  Debian  Ubuntu   
**<font style="color:#DF2A3F;">当前使用固件为 Debian</font>**

# 2.用户切换
```shell
#切换成普通用户 linaro 密码 linaro
su - linaro
```

# 3.系统软件源
```bash
#路径
/etc/apt/sources.list
#内容替换为
deb http://mirrors.aliyun.com/debian bullseye main contrib
deb-src http://mirrors.aliyun.com/debian bullseye main contrib
deb http://mirrors.aliyun.com/debian-security bullseye-security main contrib
deb-src http://mirrors.aliyun.com/debian-security bullseye-security main contrib
deb http://mirrors.aliyun.com/debian bullseye-updates main contrib
deb-src http://mirrors.aliyun.com/debian bullseye-updates main contrib
deb http://mirrors.aliyun.com/debian/ bullseye-backports main contrib
deb-src http://mirrors.aliyun.com/debian/ bullseye-backports main contrib
```

# 4.配置域名解析
```bash
#路径
/etc/resolv.conf
#添加内容
nameserver 114.114.114.114
```

# 5. 同步时间
```bash
sudo timedatectl set-timezone Asia/Shanghai
#路径
/etc/ntp.conf

#替换校时服务器
# pool 0.debian.pool.ntp.org iburst
# pool 1.debian.pool.ntp.org iburst
# pool 2.debian.pool.ntp.org iburst
# pool 3.debian.pool.ntp.org iburst
server 0.pool.ntp.org iburst
server 1.pool.ntp.org iburst
server 2.pool.ntp.org iburst
server 3.pool.ntp.org iburst
```

# 6.查看系统已安装软件
```bash
apt list --installed
```

# 7.查看可安装软件
```bash
apt list
```

# 8.卸载软件
<font style="color:rgb(0,0,0);">使用 </font><font style="color:rgb(0,0,0);">apt remove </font><font style="color:rgb(0,0,0);">来卸载软件。</font><font style="color:rgb(0,0,0);">apt </font><font style="color:rgb(0,0,0);">会解决和安装模块的依赖问题</font><font style="color:rgb(0,0,0);">,</font><font style="color:rgb(0,0,0);">并会咨询软件仓库</font><font style="color:rgb(0,0,0);">, </font><font style="color:rgb(0,0,0);">但不会 </font>

<font style="color:rgb(0,0,0);">安装本地的 deb 文件, apt 是建立在 dpkg 之上的软件管理工具。所以我们一般用 apt 管理软件</font>

```bash
#查询vim是否安装
apt list --installed | grep vim

#卸载vim
apt remove vim
```

# 9.Systemd 系统自启动服务
**<font style="color:#DF2A3F;">/lib/systemd/system </font>**

系统范围的目录，这些文件通常是由发行版的维护者创建的

**<font style="color:#DF2A3F;">/etc/systemd/system：</font>**

这个目录也包含 systemd 服务单元文件，但是它是用于本地管理员（系统管理员）自定义的服务配置。不会被/lib/systemd/system 服务覆盖。

```bash
#重新加载守护进程配置
systemctl daemon-reload

#使用 systemctl enable 建立符号链接关系
systemctl enable xxx.service


#启动服务
systemctl start xxx.service
```

假定要系统开机运行  /home/linaro/example.sh 脚本

```bash
cd /etc/systemd/system

vi example.service

#添加一下内容
[Unit]
Description=Run a Custom Script at Startup
After=network.target
[Service]
ExecStart=/home/linaro/example.sh
[Install]
WantedBy=default.target
```

<font style="color:rgb(0,0,0);">然后我们使用 systemctl daemon-reload 重新加载 systemd 守护进程配置，并使用 systemctl enable 建立符号链接关系。</font>

```bash
#重新加载守护进程配置
systemctl daemon-reload

#使用 systemctl enable 建立符号链接关系
systemctl enable example.service

#启动系统服务
systemctl start example.service 

#禁止自启动
systemctl disable example.service
```
# 10.Debian 系统配置声卡
```bash
apt-get update && apt-get install pulseaudio-utils
```