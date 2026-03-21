# 1 重置网卡名

    sudo mkdir -p /etc/systemd/network

    sudo vi /etc/systemd/network/10-wlan0.link

    内容如下
    {
        [Match]
        MACAddress=f0:a8:82:e4:97:93

        [Link]
        Name=wlan0
    }

# 2 加载驱动

    cd /usr/lib/modules

    sudo insmod /usr/lib/modules/88x2bu.ko

# 3 连接网络

## 3.1 扫描WIFI信号

    sudo nmcli dev wifi list

## 3.2 连接网络

    sudo nmcli dev wifi connect 216-5G password "XXX" ifname wlan0


