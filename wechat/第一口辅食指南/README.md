# 第一口辅食指南

浦利顿（PLODON）公众号长图文。源文件是 1080px 宽的 HTML，渲染后得到完整长图和可直接发公众号的切片。

## 交付物

- `wechat/第一口辅食指南/index.html`：可改文案和版式的源文件
- `output/第一口辅食指南/full-long.png`：完整长图
- `output/第一口辅食指南/slices/01.png` ~ `12.png`：按章节切开的图，适合公众号逐张插入

## 重新导出

```bash
cd wechat/第一口辅食指南
npm install
npm run render
```

需要本机已安装 Chrome，脚本默认使用 `/opt/google/chrome/chrome`。

## 说明

云端读不到本地 `E:\`。要对齐「预想效果」，请用 Cursor 桌面版打开该文件夹，或把这一篇的素材拷进仓库 / 拖进对话。本版按浦利顿奶油绿 / 香草白，以及 WS/T 678—2020、中国居民膳食指南 2022、WHO 2023 辅食建议重建。
