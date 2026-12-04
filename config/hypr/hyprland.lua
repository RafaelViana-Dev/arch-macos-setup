-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- HYPRLAND CONFIG (macOS Tahoe Aesthetic + MacShell)     --
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "qs -c MacShell ipc call spotlight toggle"


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME", "macOS")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "WhiteSur-Dark")
hl.env("LANG", "pt_BR.UTF-8")
hl.env("LANGUAGE", "pt_BR:pt")


-----------------------
----- PERMISSIONS -----
-----------------------

hl.config({
    ecosystem = {
        enforce_permissions = true,
    },
})

-- Permite captura de tela apenas sob demanda pelos utilitarios confiaveis
hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- Bloqueia explicitamente o Quickshell/MacShell de capturar tela ou janelas
hl.permission("/usr/bin/(qs|quickshell)", "screencopy", "deny")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 6,
        gaps_out = { top = 32, right = 12, bottom = 12, left = 12 },

        border_size = 1,

        col = {
            active_border   = "rgba(ffffff28)",
            inactive_border = "rgba(ffffff10)",
        },

        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2.6,

        -- Mantem intacta a opacidade propria do kitty (0.82)
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled        = true,
            range          = 28,
            render_power   = 3,
            offset         = { 0, 6 },
            color          = "rgba(00000055)",
            color_inactive = "rgba(00000028)",
        },

        blur = {
            enabled           = true,
            size              = 6,
            passes            = 3,
            vibrancy          = 0.20,
            new_optimizations = true,
            ignore_opacity    = true,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Curvas e molas estilo macOS
hl.curve("macOut",    { type = "bezier", points = { {0.22, 1},    {0.36, 1}    } })
hl.curve("macIn",     { type = "bezier", points = { {0.32, 0},    {0.67, 0}    } })
hl.curve("macSpring", { type = "spring", mass = 1, stiffness = 280, damping = 26 })

hl.animation({ leaf = "global",        enabled = true, speed = 6.0, bezier = "macOut" })
hl.animation({ leaf = "border",        enabled = true, speed = 4.0, bezier = "macOut" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.5, spring = "macSpring" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.2, spring = "macSpring", style = "popin 90%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 3.0, bezier = "macIn",     style = "popin 90%" })
hl.animation({ leaf = "windowsMove",   enabled = true, speed = 4.2, bezier = "macOut" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 2.8, bezier = "macOut" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 2.4, bezier = "macIn" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.0, bezier = "macOut" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.5, bezier = "macOut" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 3.5, bezier = "macOut",    style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 2.5, bezier = "macIn",     style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 2.8, bezier = "macOut" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2.2, bezier = "macIn" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4.5, bezier = "macOut",    style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 4.5, bezier = "macOut",    style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4.5, bezier = "macOut",    style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 6.0, bezier = "macOut" })

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    scrolling = {
        fullscreen_on_one_column = true,
    },
    cursor = {
        no_hardware_cursors = 1,
    },
    misc = {
        force_default_wallpaper    = 0,
        disable_hyprland_logo      = true,
        allow_session_lock_restore = true,
    },
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "br",
        kb_variant = "abnt2",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click   = true,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

hl.bind(mainMod .. " + Q",       hl.dsp.exec_cmd(terminal))
hl.bind("CTRL + SHIFT + S",      hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind(mainMod .. " + C",       hl.dsp.window.close())
hl.bind(mainMod .. " + M",       hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E",       hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen_state({ internal = 2, client = 0, action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + CTRL + F",  hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + ALT + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R",       hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P",       hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J",       hl.dsp.layout("togglesplit"))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.resize({ x = -40, y = 0 }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 40,  y = 0 }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.resize({ x = 0,   y = -40 }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.resize({ x = 0,   y = 40 }))

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

-- >>> MacShell (added by install.sh) >>>
-- Load the generated MacShell autostart and keybind module.
require("macshell")
-- Liquid Glass: blur behind the shell surfaces
hl.layer_rule({ name = "macdock",  match = { namespace = "macdock"  }, blur = true, ignore_alpha = 0.2,  no_anim = true })
hl.layer_rule({ name = "macspot",  match = { namespace = "macspot"  }, blur = true, ignore_alpha = 0.05, no_anim = true })
hl.layer_rule({ name = "macbarbg", match = { namespace = "macbarbg" }, blur = true, ignore_alpha = 0.05, no_anim = true })
hl.layer_rule({ name = "macshot",  match = { namespace = "macshot"  }, no_anim = true })
-- <<< MacShell <<<
