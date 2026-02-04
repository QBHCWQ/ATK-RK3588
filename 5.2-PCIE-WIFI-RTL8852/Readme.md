## 1：配置自动加载驱动
配置服务

/etc/systemd/system/rtl8852be.service

```bash
[Unit]
Description=Load RTL8852 WiFi driver
DefaultDependencies=no
Before=NetworkManager.service
After=systemd-udevd.service

[Service]
Type=oneshot
ExecStart=/sbin/insmod /usr/lib/modules/rtkm.ko
ExecStart=/sbin/insmod /usr/lib/modules/8852be.ko
# 等待接口真正出现
ExecStart=/bin/sh -c 'for i in $(seq 1 20); do /usr/sbin/iw dev wlP2p33s0 del && exit 0; sleep 0.2; done; exit 0'
RemainAfterExit=yes

[Install]
WantedBy=sysinit.target
```

## 2：手动配置网络
## 2.1：加载驱动
```plain
sudo insmod /usr/lib/modules/rtkm.ko

sudo insmod /usr/lib/modules/8852be.ko
```

## 2.2：连接 WIFI
连接 216-5G

```plain
sudo nmcli dev wifi connect 216-5G password "xxx" ifname wlan-RTL8852
```

删除 p2p

```bash
sudo iw dev wlP2p33s0 del
```