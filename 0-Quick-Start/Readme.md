# 1.系统软件源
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

# 2.配置域名解析
```bash
#路径
/etc/resolv.conf
#添加内容
nameserver 114.114.114.114
```

# 3. 同步时间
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

