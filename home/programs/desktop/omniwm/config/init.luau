--!strict
omniwm.keymap.set("Left Option+Left Bracket", omniwm.cmd.consumeOrExpelWindowLeft())
omniwm.keymap.set("Left Option+Right Bracket", omniwm.cmd.consumeOrExpelWindowRight())

-- niri: Mod+T = new terminal window.
local GHOSTTY = "com.mitchellh.ghostty"
omniwm.keymap.set("Left Option+T", function(ctx)
    for _, w in ctx.windows or {} do
        if w.bundleId == GHOSTTY then
            omniwm.launch({ "/usr/bin/osascript", "-e", 'tell application id "com.mitchellh.ghostty" to new window', "-e", 'tell application id "com.mitchellh.ghostty" to activate' })
            return
        end
    end
    omniwm.openApp(GHOSTTY)
end, { reads = { "windows" } })
