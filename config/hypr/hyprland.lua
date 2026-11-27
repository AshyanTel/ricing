require("monitors")
require("animations")

---------------------
---- MY PROGRAMS ----
---------------------

-- Menus
local menu = "caelestia:launcher"
local sessionM = "caelestia:session"
local emojiM = "rofimoji -a type copy"
local sshM = "rofi -show ssh"
local calcM = "rofi -show calc"
local winM = "rofi -show window -show-icons"
-- Coding, devs
local terminal = "kitty"

-- General apps
local fileManager = "kitty yazi"
local browser = "firefox"
local discordClient = "vesktop"
-- Utilities
local lockScreen = "caelestia shell lock lock"
local wallpaperSetter = "mpvpaper -pfo \"no-audio loop panscan=1.0\" '*' ~/.config/wallpaper.png"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
    hl.exec_cmd(wallpaperSetter)
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("HYPRCURSOR_SIZE", "20")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
  general = {
    gaps_in = 6,
    gaps_out = 8,

    border_size = 2,

    col = {
      active_border = {
        colors = { "rgba(cba6f7ff)", "rgba(b4befedd)" },
        angle = 90,
      },
      inactive_border = "rgba(313244ff)",
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
    allow_tearing = false,

    layout = "scrolling",
  },

  decoration = {
    rounding = 15,
    rounding_power = 2,

    -- Change transparency of focused and unfocused windows
    active_opacity = 1,
    inactive_opacity = 1,

    shadow = {
      enabled = true,
      range = 4,
      render_power = 3,
      color = "rgba(11111bff)",
    },

    blur = {
      enabled = true,
      size = 3,
      passes = 1,
      vibrancy = 0.1696,
    },
  },

  animations = {
    enabled = true,
  },

  xwayland = {
    force_zero_scaling = true,
  },
})

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
  dwindle = {
    preserve_split = true, -- You probably want this
  },
})

hl.config({
  decoration = {
    screen_shader = os.getenv("HOME") .. "/.config/hypr/shaders/saturation.frag"
  }
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
  master = {
    new_status = "master",
  },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
  scrolling = {
    fullscreen_on_one_column = true,
  },
})

----------------
----  MISC  ----
----------------

hl.config({
  misc = {
    force_default_wallpaper = -1, -- Set to 0 or 1 to disable the anime mascot wallpapers
    disable_hyprland_logo = false, -- If true disables the random hyprland logo / anime girl background. :(
  },
})

---------------
---- INPUT ----
---------------

hl.config({
  input = {
    kb_layout = "fr",
    kb_variant = "us",
    kb_model = "",
    kb_options = "",
    kb_rules = "",

    follow_mouse = 1,

    sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

    touchpad = {
      natural_scroll = true,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace",
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
  name = "epic-mouse-v1",
  sensitivity = -0.5,
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Layout cycling function
local current_layout = "scrolling"
local function cycle_layout()
  if current_layout == "dwindle" then
    current_layout = "master"
  elseif current_layout == "master" then
    current_layout = "scrolling"
  else
    current_layout = "dwindle"
  end
  hl.config({
    general = {
      layout = current_layout,
    },
  })
  -- Show notification
  hl.exec_cmd("notify-send -u low -t 1000 'Current Layout' '" .. current_layout .. "'")
end

-- local function sync_master_to_active_window()
--     if hl.get_config("general.layout") ~= "master" then
--         return
--     end

--     hl.dispatch(hl.dsp.layout("swapwithmaster master"))
-- end

-- hl.on("window.active", sync_master_to_active_window)

-- Example binds, see https:y//wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(
  mainMod .. " + M",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(
  mainMod .. " + V",
  hl.dsp.window.float({
    action = "toggle",
  })
)
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(discordClient))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + Y", cycle_layout) -- Cycle layouts: dwindle -> master -> scrolling
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(lockScreen)) -- Lock screen immediately

-- Menus
hl.bind(mainMod .. " + R", hl.dsp.global(menu))
hl.bind(mainMod .. " + CONTROL + L", hl.dsp.global(sessionM))
hl.bind(mainMod .. " + B", hl.dsp.global("caelestia:sidebar"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.global("caelestia:clearNotifs"))

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(sshM))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(winM))
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(calcM))
hl.bind(mainMod .. " + H", hl.dsp.exec_cmd(emojiM))
hl.bind(mainMod .. " + N", hl.dsp.layout("move +col"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + comma", hl.dsp.layout("swapcol l"))
-- Screenshot
hl.bind("PRINT", hl.dsp.global("caelestia:screenshot"))
hl.bind("SHIFT + PRINT", hl.dsp.global("caelestia:screenshotFreeze"))

-- Move focus with mainMod + arrow keys
hl.bind(
  mainMod .. " + left",
  hl.dsp.focus({
    direction = "left",
  })
)
hl.bind(
  mainMod .. " + right",
  hl.dsp.focus({
    direction = "right",
  })
)
hl.bind(
  mainMod .. " + up",
  hl.dsp.focus({
    direction = "up",
  })
)
hl.bind(
  mainMod .. " + down",
  hl.dsp.focus({
    direction = "down",
  })
)

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(
    mainMod .. " + " .. key,
    hl.dsp.focus({
      workspace = i,
    })
  )
  hl.bind(
    mainMod .. " + SHIFT + " .. key,
    hl.dsp.window.move({
      workspace = i,
    })
  )
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("special-ws cycle"))

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("special-ws sendcycle"))

hl.bind(mainMod .. " + CONTROL + S", hl.dsp.exec_cmd("special-ws"))
hl.bind(mainMod .. " + CONTROL + SHIFT + S", hl.dsp.exec_cmd("special-ws send"))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(
  mainMod .. " + mouse_down",
  hl.dsp.focus({
    workspace = "e+1",
  })
)
hl.bind(
  mainMod .. " + mouse_up",
  hl.dsp.focus({
    workspace = "e-1",
  })
)

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {
  mouse = true,
})
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {
  mouse = true,
})

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), {
  locked = true,
  repeating = true,
})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {
  locked = true,
  repeating = true,
})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {
  locked = true,
  repeating = true,
})
hl.bind("XF86Launch6", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {
  locked = true,
  repeating = true,
})
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), {
  locked = true,
  repeating = true,
})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), {
  locked = true,
  repeating = true,
})

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {
  locked = true,
})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {
  locked = true,
})
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), {
  locked = true,
})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {
  locked = true,
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name = "suppress-maximize-events",
  match = {
    class = ".*",
  },

  suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
  name = "move-hyprland-run",
  match = {
    class = "hyprland-run",
  },

  move = "20 monitor_h-120",
  float = true,
})

hl.window_rule({
  name = "thunderbird-special",
  match = { class = "^(thunderbird)$" },
  workspace = "special:mail",
  scrolling_width = 1,
})

hl.window_rule({
  name = "vesktop-special",
  match = { class = "^(vesktop)$" },
  workspace = "special:coms",
  scrolling_width = 1,
})

hl.window_rule({
  name = "tidal-special",
  match = { class = "^(tidal-hifi)$" },
  workspace = "special:music",
  scrolling_width = 1,
})

hl.window_rule({
    name = "steam-special",
    match = { class = "^(steam)$" },
    workspace = "special:games",
    scrolling_width = 1,
})

hl.window_rule({
    name = "kitty-open",
    match = { class = "^(kitty)$" },
})
