-- Dynamic mobile dev drawer & touch HUD buttons for Demo.unity.
-- Everything here can be redesigned and hot-reloaded from GitHub without rebuilding the APK.

local M = {}

function M.build()
    ui.clear()

    ui.add_header("Live Telemetry")
    ui.add_label("tele_hp", "HP: -- | Speed: --")
    ui.add_label("tele_ai", "Enemies: -- | Companion: --")

    ui.add_header("Combat Actions")
    ui.add_button("Spawn Wave (10)", function()
        combat.spawn_wave(10)
        ui.show_banner("WAVE SPAWNED (+10)", 1.0)
    end)
    ui.add_button("Clear Enemies", function()
        combat.clear_enemies()
    end)
    ui.add_button("Attach Lua AI (All)", function()
        local n = combat.attach_lua_ai_to_all("orbit_and_swoop")
        ui.show_banner("LUA AI ON " .. tostring(n) .. " FOES", 1.2)
    end)
    ui.add_button("Restore Default AI", function()
        combat.restore_default_ai()
        ui.show_banner("DEFAULT AI RESTORED", 1.2)
    end)

    ui.add_header("Live Balance Sliders")
    ui.add_slider("Enemy Cruise", 10, 45, tuning.get("enemy_cruise_speed"), function(v)
        tuning.set("enemy_cruise_speed", v)
    end)
    ui.add_slider("Enemy Dive", 20, 75, tuning.get("enemy_dive_speed"), function(v)
        tuning.set("enemy_dive_speed", v)
    end)
    ui.add_slider("Squad Speed Mult", 0.5, 2.5, tuning.get("squad_speed_mult"), function(v)
        tuning.set("squad_speed_mult", v)
    end)
    ui.add_slider("Dash Velocity", 25, 85, tuning.get("player_dash_velocity"), function(v)
        tuning.set("player_dash_velocity", v)
    end)
    ui.add_slider("Dash Cooldown", 0.2, 2.5, tuning.get("player_dash_cooldown"), function(v)
        tuning.set("player_dash_cooldown", v)
    end)
    ui.add_slider("Vortex Radius", 8, 40, tuning.get("vortex_radius"), function(v)
        tuning.set("vortex_radius", v)
    end)
    ui.add_slider("SlowMo Scale", 0.1, 0.8, tuning.get("slowmo_scale"), function(v)
        tuning.set("slowmo_scale", v)
    end)

    ui.add_toggle("Slow Motion", tuning.get_bool("slowmo_enabled"), function(on)
        tuning.set_bool("slowmo_enabled", on)
    end)
    ui.add_toggle("Invulnerable", tuning.get_bool("player_invulnerable"), function(on)
        tuning.set_bool("player_invulnerable", on)
    end)

    -- Persistent on-screen touch HUD buttons (stay visible when drawer is closed)
    ui.add_hud_button("DASH", "bottom_right", -24, 24, 150, 96, function()
        combat.trigger_dash()
    end, nil)

    ui.add_hud_button("VORTEX", "bottom_right", -190, 24, 160, 96, function()
        combat.start_vortex()
    end, function()
        combat.release_vortex()
    end)

    ui.add_hud_button("ALLY", "bottom_right", -24, 134, 150, 76, function()
        combat.command_companion_attack()
    end, nil)
end

function M.update_telemetry()
    local hp = combat.get_player_hp()
    local max_hp = combat.get_player_max_hp()
    local spd = math.floor(combat.get_player_speed() * 10 + 0.5) / 10
    local enemies = combat.get_enemy_count()
    local comp = combat.get_companion_state()

    ui.set_label("tele_hp", "HP: " .. tostring(hp) .. "/" .. tostring(max_hp) .. " | Speed: " .. tostring(spd))
    ui.set_label("tele_ai", "Enemies: " .. tostring(enemies) .. " | Ally: " .. tostring(comp))
end

return M
