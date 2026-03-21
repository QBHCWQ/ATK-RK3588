# 1 查看SD卡设备
```
lsblk
```
如下
```
linaro@ATK-DLRK3588:/userdata$ lsblk
NAME         MAJ:MIN RM   SIZE RO TYPE MOUNTPOINT
mmcblk0      179:0    0 115.2G  0 disk 
├─mmcblk0p1  179:1    0     4M  0 part 
├─mmcblk0p2  179:2    0     4M  0 part 
├─mmcblk0p3  179:3    0    64M  0 part 
├─mmcblk0p4  179:4    0   128M  0 part 
├─mmcblk0p5  179:5    0    32M  0 part 
├─mmcblk0p6  179:6    0    14G  0 part /
├─mmcblk0p7  179:7    0   128M  0 part /oem
└─mmcblk0p8  179:8    0 100.9G  0 part /userdata
mmcblk0boot0 179:32   0     4M  1 disk 
mmcblk0boot1 179:64   0     4M  1 disk 
mmcblk1      179:96   0  59.5G  0 disk 
└─mmcblk1p1  179:97   0  59.5G  0 part 
linaro@ATK-DLRK3588:/userdata$ 
```

# 2 挂载SD卡

## 2.1 先卸载SD卡
```
sudo umount /dev/mmcblk1p1
```
## 2.2 创建一个合适的挂载目录
```
sudo mkdir -p /media/sdcard
```
## 2.3 重新挂载到指定目录
```
sudo mount -o rw,uid=linaro,gid=linaro /dev/mmcblk1p1 /media/sdcard
```

# 3 修改fstab永久生效

## 3.1 获取SD卡的UUID
```
sudo blkid /dev/mmcblk1p1
```
如下
```
/dev/mmcblk1p1: UUID="DB7F-7AD1" BLOCK_SIZE="512" TYPE="vfat" PARTUUID="2a701df4-01"
```
## 3.2 编辑fstab文件
```
sudo vi /etc/fstab
```
## 3.3 在文件末尾添加
```
UUID=UUID="DB7F-7AD1 /media/sdcard ext4 defaults,nofail 0 0
```

