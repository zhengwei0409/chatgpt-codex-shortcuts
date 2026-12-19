# ChatGPT ↔ Codex for macOS

在 ChatGPT 桌面版中，按 **Control + Option + G** 切到 ChatGPT，按 **Control + Option + C** 切到 Codex。Control + 数字仍可选择侧边栏里的聊天。

## 恢复快捷键

1. 打开 Finder，按 Command + Shift + G，输入 `~/.codex/`。
2. 将仓库中的 `keybindings.json` 复制到该目录。如果已有同名文件，请把这两项合并到原有 JSON 数组，保留其他快捷键。
3. 按 Command + Q 退出 ChatGPT，再重新打开。

ChatGPT 使用本地文件。GitHub 保存备份，修改本地文件后不会自动同步。
