-- SUPER KEY
local mainMod = "SUPER"
local terminal = "ghostty"

-- Applications
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal)) -- Launch terminal
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("uwsm app -- google-chrome-stable")) -- Launch Google-Chrome
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("uwsm app -- zen-browser")) -- Launch browser
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd("uwsm app -- nautilus --new-window")) -- Launch file manager
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("uwsm app -- obs")) -- Launch obs
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("uwsm app -- steam")) -- Launch steam
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("uwsm app -- discord")) -- Launch discord
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd("uwsm app -- obsidian")) -- Launch obsidian
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/reload.sh")) -- Reload waybar
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("uwsm app -- virtualbox"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("uwsm app -- davinci-resolve"))
-- Windows
hl.bind(mainMod .. " + Q", hl.dsp.window.close()) -- Kill active window
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("hyprctl activewindow | grep pid | tr -d 'pid:' | xargs kill")) -- Quit active window and all open instances
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" })) -- Set active window to fullscreen
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" })) -- Maximize Window
hl.bind(mainMod .. " + N", hl.dsp.window.float({ action = "toggle" })) -- Toggle active windows into floating mode
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("hyprctl dispatch workspaceopt allfloat")) -- Toggle all windows into floating mode
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- Toggle split
-- hl.bind("SUPER + A", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("ghostty --class=local.floating -e nmtui"))
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" })) -- Move focus left
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" })) -- Move focus right
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" })) -- Move focus up
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" })) -- Move focus down
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true }) -- Move window with the mouse
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true }) -- Resize window with the mouse
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true }) -- Increase window width with keyboard
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true }) -- Reduce window width with keyboard
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true }) -- Increase window height with keyboard
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true }) -- Reduce window height with keyboard
hl.bind(mainMod .. " + G", hl.dsp.group.toggle()) -- Toggle window group
hl.bind(mainMod .. " + K", hl.dsp.layout("swapsplit")) -- Swapsplit
hl.bind(mainMod .. " + ALT + left", hl.dsp.window.swap({ direction = "left" })) -- Swap tiled window left
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.swap({ direction = "right" })) -- Swap tiled window right
hl.bind(mainMod .. " + ALT + up", hl.dsp.window.swap({ direction = "up" })) -- Swap tiled window up
hl.bind(mainMod .. " + ALT + down", hl.dsp.window.swap({ direction = "down" })) -- Swap tiled window down

hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end, { repeating = true }) -- Cycle between windows / Bring active window to the top

-- Actions
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("ghostty --class=local.floating -e bluetui"))
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("hyprsunset-toggle")) -- Toggle script
hl.bind(mainMod .. " + CTRL + O", hl.dsp.exec_cmd("ghostty --class=local.floating -e ollama-chat --quick")) -- Ollama - start a quick chat
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("waypaper")) -- Wallpaper
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("hypridle-toggle")) -- Toggle lock screen pause

-- Walker and Elephant
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("walker")) -- Launch application launcher
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("walker --theme menus -m menus:system --width 150 --minheight 1 --maxheight 600")) -- System menu
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("sh -c 'hyprshot -m region --clipboard-only'")) -- Screenshot to clipboard
hl.bind("Print", hl.dsp.exec_cmd("sh -c 'hyprshot -m region --clipboard-only'")) -- Screenshot to clipboard
hl.bind(mainMod .. " + CTRL + SHIFT + S", hl.dsp.exec_cmd("walker --theme menus -m menus:screenshots --width 295 --minheight 1 --maxheight 600")) -- Screenshot menu
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("walker -m clipboard")) -- Clipboard history
hl.bind(mainMod .. " + ALT + SPACE", hl.dsp.exec_cmd("walker --theme menus -m menus:menu --width 295 --minheight 1 --maxheight 900")) -- Main menu
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd("walker -t menus -m menus:bookmarks --maxwidth 300 --minwidth 180")) -- Bookmarks menu

-- Workspaces
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = "1" })) -- Open workspace 1
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = "2" })) -- Open workspace 2
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = "3" })) -- Open workspace 3
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = "4" })) -- Open workspace 4
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = "5" })) -- Open workspace 5
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = "6" })) -- Open workspace 6
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = "7" })) -- Open workspace 7
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = "8" })) -- Open workspace 8
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = "9" })) -- Open workspace 9
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = "10" })) -- Open workspace 10

hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = "1" })) -- Move active window to workspace 1
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = "2" })) -- Move active window to workspace 2
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = "3" })) -- Move active window to workspace 3
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = "4" })) -- Move active window to workspace 4
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = "5" })) -- Move active window to workspace 5
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = "6" })) -- Move active window to workspace 6
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = "7" })) -- Move active window to workspace 7
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = "8" })) -- Move active window to workspace 8
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = "9" })) -- Move active window to workspace 9
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = "10" })) -- Move active window to workspace 10

hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "m+1" })) -- Open next workspace
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.focus({ workspace = "m-1" })) -- Open previous workspace
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" })) -- Open next workspace
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" })) -- Open previous workspace
hl.bind(mainMod .. " + CTRL + down", hl.dsp.focus({ workspace = "empty" })) -- Open the next empty workspace

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness raise"), { repeating = true }) -- Increase brightness
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness lower"), { repeating = true }) -- Decrease brightness

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume +5"), { repeating = true }) -- Volume up
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume -5"), { repeating = true }) -- Volume down
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle")) -- Toggle mute

-- Media (requires playerctl)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("swayosd-client --playerctl play-pause")) -- Play/pause media
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("swayosd-client --playerctl play-pause")) -- Play/pause media
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("swayosd-client --playerctl next")) -- Next track
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("swayosd-client --playerctl previous")) -- Previous track

-- Lock
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock")) -- lock screen
