# WithoutBG Quick Action 中文说明

这是一个 macOS Finder 右键去背景工具，底层使用开源项目 [`withoutbg`](https://github.com/withoutbg/withoutbg)。

安装后，在 Finder 里选中一张或多张图片，右键选择 **WithoutBG Remove Background**，它会在原图旁边生成透明背景 PNG。

## 功能

- 给 Finder 增加一个右键 Quick Action：**WithoutBG Remove Background**
- 支持 `PNG`、`JPG`、`JPEG`、`WebP`
- 输出文件直接放在原图旁边，命名为：

```text
原文件名-transparent.png
```

- 图片处理使用本地 ONNX 模型，不使用 macOS 自带的 Remove Background
- 第一次使用时自动为当前用户创建 Python 环境并安装 `withoutbg`

## 是否联网

日常处理图片是本地运行。

第一次使用时，如果本机还没有模型缓存，`withoutbg` 会从 Hugging Face 下载 `withoutbg/focus` 模型。模型下载完成后，后续处理不需要上传图片。

本项目没有启用 withoutbg 的 API 模式，不会主动把图片传到第三方服务。

## 安装方式

打开发布页里的 `.pkg` 安装包即可。

安装包会放置：

```text
/usr/local/bin/withoutbg-finder
/Library/Services/WithoutBG Remove Background.workflow
```

首次使用时，会在当前用户目录下创建：

```text
~/Library/Application Support/WithoutBGQuickAction/
~/.cache/huggingface/hub/models--withoutbg--focus/
```

如果右键菜单里暂时看不到，可以重启 Finder，或者退出登录后重新登录。

## 构建安装包

```bash
./tools/build-pkg.sh 1.0.0
```

生成文件在：

```text
dist/WithoutBG-Quick-Action-1.0.0.pkg
```

默认构建的是未签名安装包，macOS 可能会提示安全警告。公开分发时，建议使用 Apple Developer ID 签名并公证。

## 卸载

```bash
./tools/uninstall.sh
```

卸载脚本会删除系统里的 Quick Action 和命令行入口，但不会删除每个用户自己的模型缓存。

如果想手动删除用户缓存：

```bash
rm -rf "$HOME/Library/Application Support/WithoutBGQuickAction"
rm -rf "$HOME/.cache/huggingface/hub/models--withoutbg--focus"
```

## 为什么不用 macOS 自带去背景

macOS 自带的 **Remove Background** 很方便，但不同类型图片效果不稳定。这个项目提供一个独立的 withoutbg 版本，让你可以在右键菜单里选择另一个本地 AI 去背景方案。
