本仓库为 FFmpeg-Rockchip 代码仓库

相关github项目为  https://github.com/nyanmisaka/ffmpeg-rockchip

项目配置使用&快速上手
How-To-Use&How-To-Use.md

板端编译安装运行，目前在 Linux6.10 Linux5.10 Debian11/Debain12 验证功能稳定

如果你不想编译的话，可以直接安装package下的文件即可

使用可以直接拷贝 package目录下的 include lib 文件夹到板端即可

cd FFmpeg-Rockchip/package/include/

sudo cp -r * /usr/include/

cd FFmpeg-Rockchip/package/lib/

sudo cp -r * /usr/lib/

命令行传参使用参见 FFmpeg-Rockchip.sh

