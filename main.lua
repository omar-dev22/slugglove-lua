-- Entry point for SlugGlove Demo Lua hot-reload runtime.
-- Edit and push this folder to your lightweight GitHub Lua repo to update live on mobile.

local tuning_mod = require("tuning")
local ui_mod = require("mobile_ui")
require("ai_experiment")

local telemetry_timer = 0.0

function on_init()
    tuning_mod.apply()
    ui_mod.build()
    print("Demo Lua initialized (" .. lua_sys.get_source() .. ")")
end

function on_reload()
    tuning_mod.apply()
    ui_mod.build()
    ui.show_banner("LUA RELOADED (" .. lua_sys.get_source() .. ")", 1.4)
    print("Demo Lua hot-reloaded v" .. tostring(lua_sys.get_reload_version()))
end

function on_update(dt)
    telemetry_timer = telemetry_timer + dt
    if telemetry_timer >= 0.25 then
        telemetry_timer = 0.0
        ui_mod.update_telemetry()
    end
end
