# 终端斗地主 (Terminal Dou Dizhu)

跨平台（**Windows / macOS / Linux**）免依赖全屏终端斗地主，采用手机版三人上桌布局 + 大尺寸堆叠扑克牌，解压/安装即玩。

<p align="center">
  <img src="assets/demo.gif" alt="终端斗地主实机演示（选牌出牌 / 炸弹 / 老板键 / 经典主题 / 联机大厅）" width="880" />
</p>

| 摸鱼暗黑主题（默认） | 经典棋牌室绿桌 (`--theme classic`) | 一键老板键 (`B` / `Tab`) |
| :---: | :---: | :---: |
| ![摸鱼暗黑主题](assets/stealth.png) | ![经典绿桌主题](assets/classic.png) | ![老板键伪装界面](assets/boss.png) |

- **开箱即用**：原生编译独立可执行文件，**无需安装 Python 或任何运行环境**，自带跨平台音效。
- **局域网 / 联机开黑**：支持 **2~3 人联机**，空位自动补智能 AI，支持局域网自动发现（`--lan`）、中途断线 AI 自动托管，以及独立服务器模式（`--server-only`）。
- **摸鱼友好**：默认启用低调暗黑终端主题（透明融入终端底色，远看像 `lazygit` / `k9s`），内置一键**老板键**（联机等待期间也可秒切，切回自动同步最新牌局）。

---

## 快速安装

### 一键安装（推荐）

- **macOS / Linux**：
  ```bash
  curl -fsSL https://raw.githubusercontent.com/tui-game/doudizhu/main/install.sh | bash
  ```

- **Windows（PowerShell，推荐使用 Windows Terminal）**：
  ```powershell
  irm https://raw.githubusercontent.com/tui-game/doudizhu/main/install.ps1 | iex
  ```

### 手动下载

前往 [**Releases 页面**](https://github.com/tui-game/doudizhu/releases/latest) 下载对应系统的压缩包，解压后即可运行 `ddz`（Windows 为 `ddz.exe`）：

| 平台 | 文件名 | 说明 |
| --- | --- | --- |
| Windows (x64) | `ddz-windows-x64.zip` | 推荐使用 Windows Terminal (`wt`) 运行 `ddz.exe` |
| macOS (Apple Silicon M1/M2/M3/M4) | `ddz-macos-arm64.tar.gz` | 首次手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./ddz` |
| macOS (Intel) | `ddz-macos-x64.tar.gz` | 首次手动解压如被系统拦截可执行 `xattr -d com.apple.quarantine ./ddz` |
| Linux (x64) | `ddz-linux-x64.tar.gz` | 解压后直接运行 `./ddz` |

---

## 怎么玩

### 1. 单机打 AI

```bash
# 默认：低调摸鱼暗黑主题 + 全屏方向键选牌
ddz

# 经典棋牌室绿桌白牌主题
ddz --theme classic

# 打字出牌模式（如输入 3334 / 78910J / SJ BJ / p）
ddz --text

# 观战模式（三名 AI 自动对战一局）
ddz --auto --speed 0.4

# 启动时静音（局内也可按 S 随时开关）
ddz --mute
```

### 2. 局域网 / 联机一起玩（2~3 人组局，缺位补 AI）

1. **房主开房**：
   ```bash
   ddz --host --name 张三
   ```
   大厅会自动展示本机局域网地址与可直接复制的加入命令；满 3 人或仅有 1~2 人时，房主随时按 `Enter` 即可开局（未满座位自动由智能 AI 补位）。

2. **同局域网好友自动发现加入**：
   ```bash
   ddz --lan --name 李四
   ```

3. **指定 IP 加入（局域网 / Tailscale / ZeroTier / 公网服务器均适用）**：
   ```bash
   ddz --join 192.168.1.100 --name 李四
   # 指定非默认端口：
   ddz --join 192.168.1.100:19888 --name 王五
   ```

4. **独立服务器模式（挂在公司内网或云服务器上随时开黑）**：
   ```bash
   ddz --server-only --port 19888
   ```

> **端口提示**：联机使用 `TCP 19888`（可用 `--port` 自定义），局域网自动发现使用 `UDP 19889`。如果防火墙弹窗提示，点击允许或放行对应端口即可。

---

## 交互快捷键

| 按键 | 功能 |
| --- | --- |
| `←` / `→` 或 `A` / `D` | 左右移动选牌光标 / 切换叫分与加倍按钮 |
| `Space` / `↑` / `↓` | 选中 / 取消选中当前牌（联机等待别人出牌时也支持提前预选） |
| `Enter` | 出牌 / 确认叫分与加倍 / 要不起时直接过牌 / 房主开局 |
| `P` / `0` | 不出（过牌） |
| `H` | 智能提示（重复按可循环切换候选出牌） |
| `C` / `Esc` | 清空当前选牌 |
| `M` | 显示 / 隐藏记牌器 |
| `B` / `Tab` | **老板键**（瞬间静音并切换为假集群监控/构建日志界面，按任意键秒回牌局） |
| `S` | 开启 / 静音音效 |
| `V` | 实时切换配色（摸鱼暗黑 ↔ 经典绿桌） |
| `T` | 切换方向键选牌模式 / 打字输入模式（单机模式） |
| `Q` | 退出游戏 / 离开房间 |

---

## 常见问题

- **Windows 终端显示错位或无颜色？** 请使用 **Windows Terminal**（Win11 系统自带，Win10 可在微软商店安装），并将窗口适当拉大（推荐至少 90×28）。
- **macOS 提示“无法验证开发者”？** 使用上方一键安装脚本会自动处理；若手动下载解压，运行 `xattr -d com.apple.quarantine ./ddz` 后即可正常打开。
- **如何卸载？**
  - macOS / Linux：`rm -f ~/.local/bin/ddz`
  - Windows：删除 `%LOCALAPPDATA%\ddz` 目录即可。
