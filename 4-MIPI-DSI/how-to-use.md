# 1：修改为横屏
## 1.1：查看当前显示信息
```bash
xrandr
```

输出信息为

```bash
Screen 0: minimum 320 x 200, current 1920 x 1080, maximum 16384 x 16384
HDMI-1 disconnected primary (normal left inverted right x axis y axis)
HDMI-2 disconnected (normal left inverted right x axis y axis)
DSI-1 connected 1920x1080+0+0 right (normal left inverted right x axis y axis) 0mm x 0mm
   1080x1920     53.93*+
DP-1 disconnected (normal left inverted right x axis y axis)
DP-2 disconnected (normal left inverted right x axis y axis)
```

## 1.2：通过内核查看显示信息
```bash
sudo cat /sys/kernel/debug/dri/0/summary
```

输出信息为

```bash
Video Port0: DISABLED
Video Port1: DISABLED
Video Port2: DISABLED
Video Port3: ACTIVE
    Connector: DSI-1
        bus_format[100a]: RGB888_1X24
        overlay_mode[0] output_mode[0] color_space[0], eotf:0
    Display mode: 1080x1920p54
        clk[119000] real_clk[119000] type[0] flag[a]
        H: 1080 1090 1096 1128
        V: 1920 1940 1946 1956
    Esmart3-win0: ACTIVE
        win_id: 11
        format: XR24 little-endian (0x34325258) SDR[0] color_space[0] glb_alpha[0xff]
        rotate: xmirror: 0 ymirror: 0 rotate_90: 0 rotate_270: 0
        csc: y2r[0] r2y[0] csc mode[0]
        zpos: 3
        src: pos[0, 0] rect[1080 x 1920]
        dst: pos[0, 0] rect[1080 x 1920]
        buf[0]: addr: 0x00000000ee7ef000 pitch: 4352 offset: 0
```

## 1.3：旋转屏幕
自动旋转为横屏

```bash
xrandr -o right
```

向右旋转90度

```bash
xrandr --output DSI-1 --rotate right
```

配置自动旋转

sudo vi /etc/X11/xorg.conf.d/20-modesetting.conf

```bash
Section "Device"
    Identifier  "Rockchip Graphics"
    Driver      "modesetting"

### Use Rockchip RGA 2D HW accel
#    Option      "AccelMethod"    "exa"

### Use GPU HW accel
    Option      "AccelMethod"    "glamor"

    Option      "DRI"            "2"

### Set to "always" to avoid tearing, could lead to up 50% performance loss
    Option      "FlipFB"         "none"

### Limit flip rate and drop frames for "FlipFB" to reduce performance lost
#    Option      "MaxFlipRate"    "60"

    Option      "NoEDID"         "true"
    Option      "UseGammaLUT"    "true"
EndSection

Section "Screen"
    Identifier  "Default Screen"
    Device      "Rockchip Graphics"
    Monitor     "Default Monitor"
EndSection

### Valid values for rotation are "normal", "left", "right"
Section "Monitor"
    Identifier  "Default Monitor"
    Option      "Rotate" "right"
EndSection
```

## 2：校正触摸方向
安装工具

```bash
sudo apt update
sudo apt install xinput libinput-tools
```

查看触摸屏设备

```bash
xinput list
```

```bash
⎡ Virtual core pointer                          id=2    [master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer                id=4    [slave  pointer  (2)]
⎜   ↳ dsi0_ts_gt9xx                             id=8    [slave  pointer  (2)]
⎣ Virtual core keyboard                         id=3    [master keyboard (2)]
    ↳ Virtual core XTEST keyboard               id=5    [slave  keyboard (3)]
    ↳ adc-keys                                  id=6    [slave  keyboard (3)]
    ↳ headset-keys                              id=7    [slave  keyboard (3)]
    ↳ rk805 pwrkey                              id=9    [slave  keyboard (3)]
```

测试触摸旋转

```bash
# 测试屏幕旋转（如果还没旋转的话）
xrandr --output DSI-1 --rotate right

# 测试触摸旋转（使用设备名称）
xinput set-prop "dsi0_ts_gt9xx" 'Coordinate Transformation Matrix' 0 1 0 -1 0 1 0 0 1

# 或者使用设备ID（8）
xinput set-prop 8 'Coordinate Transformation Matrix' 0 1 0 -1 0 1 0 0 1
```

创建触摸屏旋转配置文件

```bash
sudo vi /etc/X11/xorg.conf.d/30-touchscreen-rotation.conf
```

```bash
Section "InputClass"
    Identifier "Touchscreen Rotation"
    # 匹配您的触摸屏设备名称
    MatchProduct "dsi0_ts_gt9xx"
    Driver "libinput"
    # 向右旋转90度的变换矩阵
    Option "TransformationMatrix" "0 1 0 -1 0 1 0 0 1"
EndSection
```