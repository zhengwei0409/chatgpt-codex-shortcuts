# ChatGPT ↔ Codex for macOS

在 ChatGPT 前台按 **Option + Command + G** 回到 Chat，按 **Option + Command + C** 切到 Codex。切到其他 App 后，Hammerspoon 会释放这两个快捷键。

这份配置适用于同一窗口有 Chat、Work、Codex 的 ChatGPT。先确认 Control + 1 和 Control + 3 可以切换模式。如果你的 Codex 在 Control + 2，修改 switch.lua 中的 `c = "3"` 为 `c = "2"`。

## 安装或更新

1. 用 `brew install --cask hammerspoon` 安装 Hammerspoon。
2. 在项目目录执行以下命令。已有同名模块时会更新它。

```sh
mkdir -p ~/.hammerspoon
cp switch.lua ~/.hammerspoon/chatgpt_switch.lua
```

3. 在 `~/.hammerspoon/init.lua` 加入以下一行，只需一次。

```lua
chatgptSwitch = require("chatgpt_switch")
```

4. 启动 Hammerspoon，在 System Settings → Privacy & Security → Accessibility 允许 Hammerspoon。点击菜单栏 Hammerspoon → Reload Config。
5. 如需改键，编辑 switch.lua 顶部的 modifiers 和 shortcuts，重新执行第 2 步并 Reload Config。

卸载时删除 init.lua 中上面那行，移除 chatgpt_switch.lua，再 Reload Config。
