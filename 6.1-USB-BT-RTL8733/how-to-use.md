## 未解决蓝牙连接问题

# 1 加载驱动

    cd /usr/lib/modules

    sudo insmod /usr/lib/modules/rtk_btusb.ko

# 2 查看 BT 网卡

    hciconfig -a


# 3 安装并使用蓝牙工具

    sudo apt update

    sudo apt install -y bluez


# 4 连接蓝牙

## 4.1 启动蓝牙服务

    sudo systemctl enable bluetooth

    sudo systemctl start bluetooth
