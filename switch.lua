-- ChatGPT for macOS, with Chat, Work and Codex in one window.
local modifiers = {"alt", "cmd"}
local shortcuts = {g = "g", c = "c"} -- custom key -> Control + Option + key in keybindings.json

local function chatGPT()
    local app = hs.application.frontmostApplication()
    if app and app:bundleID() == "com.openai.codex" and app:name() == "ChatGPT" then
        return app
    end
end

local keys = {}
for key, target in pairs(shortcuts) do
    keys[key] = hs.hotkey.new(modifiers, key, function()
        local app = chatGPT()
        if app then
            hs.eventtap.keyStroke({"ctrl", "alt"}, target, 10000, app)
        end
    end)
end

local function update()
    local active = chatGPT()
    for _, hotkey in pairs(keys) do
        if active then hotkey:enable() else hotkey:disable() end
    end
end

local watcher = hs.application.watcher
local listener = watcher.new(function(_, event)
    if event == watcher.activated or event == watcher.deactivated then
        update()
    end
end)
listener:start()
update()
return {listener = listener, keys = keys}
