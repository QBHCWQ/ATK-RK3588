# 1：说明
<font style="color:rgb(28, 30, 33);">ATK-DLRK3588板载了一个RTL8733BU芯片，此芯片是WIFI和蓝牙二合一。</font>

<!-- 这是一张图片，ocr 内容为： -->
![](https://cdn.nlark.com/yuque/0/2026/png/43235431/1767276728013-d10f6a51-346e-4972-8443-307d35c9ea24.png)

# 2：在 Buildroot 系统中使用 USB_WIFI
使用说明参见链接文档

```plain
https://wiki.alientek.com/docs/Boards/Linux/DLRK3588/DLRK3588%20%E5%BF%AB%E9%80%9F%E4%BD%93%E9%AA%8C%E6%89%8B%E5%86%8C/function_test/3.12_usbwifi
```

# 3：在 Debian 系统中使用 WIFI
永久配置

```plain
sudo mkdir -p /etc/systemd/network

sudo vi /etc/systemd/network/10-RTL8733.link

{

[Match]
MACAddress=f0:a8:82:e4:97:93

[Link]
Name=wlan-RTL8733

}
```

## 3.1：加载驱动
```plain
sudo insmod /usr/lib/modules/8733bu.ko
```

## 3.2： 扫描WIFI信号
```plain
sudo nmcli dev wifi list
```

## 3.3：连接 WIFI
216-5G

```plain
sudo nmcli dev wifi connect 216-5G password "xxx" ifname wlan-RTL8733
```

## 3.4：查看已有连接
```plain
nmcli connection show
```

## 3.5：删除已有连接
```plain
sudo nmcli connection delete Sensing_5G
```