# WinRust 个人补丁

WinRust 的个性化修改：

- 任务栏网速双行紧凑显示：上传在上、下载在下，设置中提供紧凑双行选项
- 灵动岛内容暂存：文件/文字/图片拖入暂存 7 天，点击展开列表，按住卡片拖出粘贴；右键卡片后整卡红色删除按钮，左键确认删除记录

## 文件

- `WinRust-personal.patch` — 相对 `cc0bb63` 的完整补丁（也可由 `payload/` 还原）
- `WinRust-personal-fix-island-drop-zone.patch` — 完整补丁之后应用的修复：拖放助手跟随灵动岛位置，显示器分辨率/缩放变化后拖入仍生效
- `payload/` — 补丁 gzip 压缩后的 base64 分段
- `restore-patch.ps1` — 在本目录运行，还原 `WinRust-personal.patch` 并校验 SHA-256
- `deploy-topbar.ps1` — 替换 `C:\Program Files\topbar\topbar.exe` 并重启 `topbar` 计划任务（需要管理员）
- `disable-autoupdate.reg` — 关闭 WinRust 自动更新（双击导入）

## 还原补丁

```powershell
.\restore-patch.ps1
```

## 应用补丁

在基线为 `cc0bb63` 的 WinRust 仓库中：

```powershell
git switch -c personal/custom cc0bb63
git apply C:\path\to\WinRust-personal.patch
git apply C:\path\to\WinRust-personal-fix-island-drop-zone.patch
```

后续上游发布新版本时，在 `personal/custom` 分支执行 `git rebase <新版本标签>`，构建并部署 `topbar`。
