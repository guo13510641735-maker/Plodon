# 浦利顿

浦利顿（PLODON）公众号内容仓库。Cloud Agent 环境已按**简体中文**配置，方便你直接使用。

## 把 Cursor 界面改成中文（你的电脑上操作一次）

Cloud Agent 改不了你本机 Cursor 窗口的语言。请在 Cursor 桌面版里做一次：

1. 按 `Ctrl+Shift+X`（Mac 用 `Cmd+Shift+X`）打开扩展。
2. 搜索并安装 **Chinese (Simplified) Language Pack**（Microsoft，扩展 ID：`MS-CEINTL.vscode-language-pack-zh-hans`）。
3. 按 `Ctrl+Shift+P`（Mac 用 `Cmd+Shift+P`），运行 **Configure Display Language** / **配置显示语言**。
4. 选择 `zh-cn`，按提示重启 Cursor。

说明：语言包会翻译菜单、设置、面板等编辑器界面。Cursor 自己的 Agent / Chat 部分目前仍可能显示英文，这是产品限制，不是仓库配置问题。

本仓库已推荐该语言包（`.vscode/extensions.json`），并用规则要求 Agent 用简体中文回复。

## 云端环境里已经配好的

以后新开的 Cloud Agent（保存环境配置之后）会带上：

- 系统语言：`zh_CN.UTF-8`
- 时区：`Asia/Shanghai`
- 中文字体：Noto CJK、文泉驿微米黑
- Git：中文文件名正常显示

本地或这台机器上也可以手动执行：

```bash
./scripts/cloud-install.sh
```

## 本地素材

Cloud Agent **读不到**你电脑上的 `E:\`。要把整份工作目录一次性放进仓库，不要按素材逐个发送。

本地路径：`E:\2026\08\0812\公众号内容`

用 Cursor 桌面版直接打开 `E:\2026\08\0812\公众号内容` 这一层，本地 Agent 就能读里面的稿件、预想效果和资料。
