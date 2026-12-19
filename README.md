# ChatGPT ↔ Codex for macOS

在 ChatGPT 窗口中使用以下快捷键。原来的 Control + 数字仍然可以选择 sidebar 里的聊天。

| 模式 | App 直接绑定 | Hammerspoon 快捷键 |
| --- | --- | --- |
| ChatGPT | Control + Option + G | Option + Command + G |
| Codex | Control + Option + C | Option + Command + C |

## App 设置

将 keybindings.json 放到 ~/.codex/ 目录。如果已有此文件，请将两个条目合并到原有 JSON 数组，保留其他设置。退出并重新打开 ChatGPT 后，先测试表格中间一列。

这里使用 ChatGPT 桌面版的内部命令 switchToChatGpt 和 switchToMode3。不同版本可能更改或停用这些命令。如果没有切换模式，请检查 App 的 Keyboard Shortcuts 设置。

## Hammerspoon 设置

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
5. 测试表格右侧一列。切到其他 App 后，Hammerspoon 会释放这两个快捷键。

如需改键，编辑 switch.lua 顶部的 modifiers 和 shortcuts 左侧键名，重新执行第 2 步并 Reload Config。

卸载时从 keybindings.json 中移除这两项并重启 ChatGPT。删除 init.lua 中上面那行，移除 chatgpt_switch.lua，再 Reload Config。
