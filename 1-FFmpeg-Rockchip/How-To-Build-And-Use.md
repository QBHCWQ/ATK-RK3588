# 一：RK MPP 介绍
	 MPP（Media Process Platform）全称为媒体处理平台，它是 RK 提供的一个用于进行视频硬编解码的库。通过 MPP，我们就可以使用 RK 芯片的 VPU（Video Process Unit，视频处理单元）对我们的视频进行硬件编解码，从而减少 CPU 的负担，加快编解码速度。

# 二：RK RGA介绍
	 RGA（Raster Graphic Acceleration Unit）是一个独立的 2D 硬件加速器，可用于加速点/线绘制，执行图像缩放、旋转、bitBlt、alpha混合等常见的2D图形操作。

 有时候我们在进行视频帧处理过程中，可能会对它进行缩放，比如摄像头捕获的是 2160P 的画面，我们想缩小到 1080P，传统的方式是使用 CPU 处理，但这会造成 CPU 的处理负担，而 RGA 提供了这个功能，可以把图形的缩放、旋转等方式放到这个硬件加速器中，加速处理。

# 三：ffmpeg&&ffmpeg-rockchip介绍
		FFmpeg 是一个支持解码、编码、转码和流式传输多种媒体格式的多媒体框架。而 ffmpeg-rockchip 是在 FFmpeg 的基础上，封装了 MPP 编解码和 RGA 2D 图形加速功能，使得我们可以使用 FFmpeg 的 api 就能实现 MPP 和 RGA 的功能，并调用RK芯片的VPU实现硬件编解码，大大降低开发成本。

		配置完ffmpeg-rockchip的环境后，在~/dev/ffmpeg/libavcodec/文件夹下可以发现在ffmpeg的编码器中封装了rkmpp的编解码器库，比如rkmppdec rkmppenc等等。

# 四：安装环境工具
```plain
sudo apt install build-essential cmake meson ninja-build pkg-config 
```

```plain
sudo apt install libdrm-dev zlib1g-dev libjpeg-dev libpng-dev \
libx264-dev libx265-dev libvpx-dev libfdk-aac-dev \
libopus-dev libssl-dev libasound2-dev
```

```plain
sudo apt install yasm nasm 
```

# 五：下载&编译&安装rkmpp
```plain
mkdir -p ~/dev && cd ~/dev 
```

```plain
 git clone -b jellyfin-mpp --depth=1 https://github.com/nyanmisaka/mpp.git rkmpp
 或：
 git clone -b jellyfin-mpp --depth=1 git@github.com:nyanmisaka/mpp.git rkmpp
```

```plain
cd rkmpp
mkdir rkmpp_build && cd rkmpp_build
```

```plain
cmake -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON -DBUILD_TEST=ON ..
```

```plain
make
sudo make install
```

# 六：下载&编译&安装rkrga
安装 Meson和 Ninja

```plain
sudo apt install meson ninja-build
```

克隆RGA仓库

```plain
cd ~/dev
git clone -b jellyfin-rga --depth=1 git@github.com:nyanmisaka/rk-mirrors.git rkrga
或：
git clone -b jellyfin-rga --depth=1 https://github.com/nyanmisaka/rk-mirrors.git rkrga
```

使用 Meson 配置项目

```plain
cd ~/dev/rkrga
meson setup rkrga_build --prefix=/usr --libdir=lib --buildtype=release --default-library=shared -Dcpp_args=-fpermissive -Dlibdrm=false -Dlibrga_demo=false
```

配置构建目录

	meson configure rkrga_build | cat

# 七：构建FFmpeg
克隆 FFmpeg 仓库

```plain
cd ~/dev
git clone --depth=1 git@github.com:nyanmisaka/ffmpeg-rockchip.git ffmpeg
或：
git clone --depth=1 https://github.com/nyanmisaka/ffmpeg-rockchip.git ffmpeg
cd ffmpeg
```

配置FFmpeg 

```plain
./configure --prefix=/usr --enable-gpl --enable-version3 --enable-libdrm --enable-rkmpp --enable-rkrga --enable-alsa | cat
```

编译FFmpeg

```plain
make
sudo make iinstall
```

# 八：环境检查
```plain
ffmpeg -decoders | grep rkmpp
ffmpeg -encoders | grep rkmpp
ffmpeg -filters | grep rkrga
```

# 九：修改当前用户访问对应文件的权限
修改 /dev/dri 目录下的文件权限

```plain
sudo chmod 666 /dev/dri/card0 /dev/dri/card1 /dev/dri/renderD128 /dev/dri/renderD129
```

修改 /dev/dma_heap 目录下的文件权限

```plain
sudo chmod 666 /dev/dma_heap/cma /dev/dma_heap/cma-uncached /dev/dma_heap/system /dev/dma_heap/system-dma32 /dev/dma_heap/system-uncached /dev/dma_heap/system-uncached-dma32
```

修改 /dev/rga 的文件权限

```plain
sudo chmod 666 /dev/rga
```

修改 /dev/mpp_service 的文件权限

```plain
sudo chmod 666 /dev/mpp_service
```

# 九：测试是否启用硬件编码&查看VPU
查看VPU

```plain
echo 0x0100 | sudo tee /sys/module/rk_vcodec/parameters/mpp_dev_debug | cat
dmesg -w | cat
```

测试编码

```plain
ffmpeg -f lavfi -i testsrc2=s=1920x1080,format=nv12 -c:v hevc_rkmpp -qp_init 26 -profile:v main -level 4.1 -g:v 100 -vframes 5000 -y /tmp/tmp.mp4
```

命令参数解释：

**-f lavfi：**-f 选项指定输入格式，lavfi 是 FFmpeg 中的一个虚拟设备，用于生成来自 FFmpeg 内部的滤镜或测试源的数据流。

**-i testsrc2=s=1920x1080,format=nv12：-i** 选项指定输入文件或输入流。这里使用的是 lavfi 生成的测试源（testsrc2），它会产生一个测试图像作为视频流。生成的视频分辨率为 1920x1080，格式为 nv12。

**-c:v hevc_rkmpp：**指定使用 rockchip 的硬件加速编码器。

**-qp_init 26：**设置视频编码的初始量化参数（QP, Quantization Parameter），数值越小，视频质量越高，但文件越大；数值越大，视频质量降低但文件较小。

**-profile:v main：**设置视频编码的配置文件，这里是根据编码器提供的选项来设置的，通过上面的那个命令就可以知道编码器的参数选项有哪些。

**-level 4.1：**设置编码的级别。

**-g:v 100：**设置 GOP（Group of Pictures）的大小，也就是 I 帧间的间隔。-g:v 100 意味着每 100 帧插入一个 I 帧。

**-vframes 5000：**指定输出视频的帧数。

**-y：**表示在输出文件已存在时自动覆盖输出文件，而不进行提示。

