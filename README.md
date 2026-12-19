# ChatGPT ↔ Codex shortcuts for macOS

Switch between ChatGPT and Codex in the same desktop window. These two custom shortcuts use the app’s own settings, so you don’t need Hammerspoon or any extra software.

| To open | Hold these keys | Then press |
| --- | --- | --- |
| ChatGPT | Control ⌃ + Option ⌥ | **G** |
| Codex | Control ⌃ + Option ⌥ | **C** |

Think **G** for GPT and **C** for Codex. Your Control + number shortcuts still select chats in the sidebar.

## Set up the shortcuts

Before you start, make sure you can already switch between ChatGPT and Codex in the ChatGPT app on your Mac. This setup only adds keyboard shortcuts.

1. Open [keybindings.json](./keybindings.json) on GitHub and click **Download raw file**.
2. In Finder, press **Command + Shift + G** to open **Go to Folder**.
3. Paste `~/.codex/` and press **Return**.
4. If the folder has no `keybindings.json`, copy the downloaded file into it. If you already have one, **keep your existing file** and follow the merge instructions below.
5. Quit ChatGPT with **Command + Q**, then reopen it.

To test, click inside the ChatGPT window. Hold **Control + Option**, press **C** to open Codex, then press **G** to return to ChatGPT.

### Already have a keybindings.json file?

Make a backup first. Open your existing file in a plain-text editor and paste the two lines below just before the closing `]`. If you already have entries, add a comma after the last one before pasting.

```text
  {"command": "switchToChatGpt", "key": "Ctrl+Alt+G"},
  {"command": "switchToMode3", "key": "Ctrl+Alt+C"}
```

Save the file and restart ChatGPT. In the file, `Alt` means the **Option** key on your Mac.

## If nothing happens

- Check that the file is named `~/.codex/keybindings.json` and doesn’t end in `.txt`.
- Use **Control** ⌃ and **Option** ⌥ together. The Command ⌘ key is only used during setup.
- If you merged settings, check for missing commas or another shortcut using the same keys.

## Undo the changes

Restore your backup, or remove the two entries you added. If you created the file just for these shortcuts, move it to the Trash. Restart ChatGPT to apply the change.
