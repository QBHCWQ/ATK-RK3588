# 1：配置说明
<font style="color:rgb(0,0,0);">ATK-DLRK3588 支持 MIPI CSI 摄像头，正点原子为此开发板配套摄像头目前只支持 IMX415（800W 像素）。</font>

<font style="color:rgb(0,0,0);">请注意，出厂 Linux 系统默认配置了 MIPI CSI1 和 MIPI CSI3 接口。</font>

<!-- 这是一张图片，ocr 内容为： -->
![](https://cdn.nlark.com/yuque/0/2025/png/43235431/1751522848502-91b26076-0ca1-4fb0-b1fa-dcec78f56030.png)

<font style="color:rgb(0,0,0);">请你将摄像头模块插 在中间两个 CSI 接口中的任意一个接口上。</font>

<font style="color:rgb(0,0,0);">在 Linux 上暂时还不支持 4 个 MIPI 摄像头，原因 是 RK 在使用四个摄像头时还有一些 BUG，所以我们只配置了两个！但是硬件是支持的，我们 在安卓系统上测试过！</font>

<font style="color:rgb(255,0,0);">请插这两个位置的其中一个，当然如果你有两个摄像头，同时插上都可以的！</font>

<font style="color:rgb(0,0,0);">安装方法是摄像头镜头不朝向核心板，请勿插反，及插偏座子，可能会导致烧坏模块，</font>

<font style="color:rgb(0,0,0);">如 下图所示：</font>

<!-- 这是一张图片，ocr 内容为： -->
![](https://cdn.nlark.com/yuque/0/2025/png/43235431/1751522830760-9a4a76aa-d32f-4cdb-adde-c5e210a3d644.png)

# 2：系统节点说明
<font style="color:rgb(0,0,0);">默认出厂内核里，其中，摄像头可能是 video22 节点或者 video31 节点，看你插在了 CSI3 还是 CSI1。</font>

```makefile
CSI3    video22

CSI1    video31
```



<font style="color:rgb(0,0,0);">MIPI 摄像头是可以 取可用分辨率范围内任意取分辨率的，当然有最小范围，具体查看 RK 源码。</font>

<font style="color:rgb(0,0,0);">比如你可以取 1000x1000 都可以。</font>

<font style="color:rgb(0,0,0);">注意，下面指令使用了最大分辨率显示，可能会显示到屏幕之外，请你根据个人屏幕分辨率修改，</font>

<font style="color:rgb(0,0,0);">如 3840x2160 分辨率，对应修改下面的 width 和 height 即可</font>

```makefile
v4l2-ctl -V --set-fmt-video=width=3840,height=2160,pixelformat=UYVY --stream-mmap -d /dev/video31
```

相机取流输出画面

```bash

gst-launch-1.0 v4l2src device=/dev/video31 ! video/x-raw,format=NV12,width=3840,height=2160,framerate=30/1 ! autovideosink

```



















