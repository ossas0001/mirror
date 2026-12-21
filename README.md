# 镜子 Mirror

一个 macOS 小程序：打开就自动启动电脑摄像头、全屏显示，并且把画面左右翻转，看起来就跟照镜子一样。

## 编译

需要 macOS 12+ 和 Xcode 命令行工具（`xcode-select --install`）。

```bash
./build.sh
```

会在当前文件夹生成 `镜子.app`，双击打开即可。第一次打开时允许摄像头权限。

## 操作

- **Esc** 或 **Cmd+Q**：退出
