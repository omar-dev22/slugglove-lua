-- Live balance overrides for Demo.unity.
-- Safe baseline values (leave nil or commented to keep scene/preset defaults intact).

local M = {}

M.overrides = {
    -- Uncomment any key below to override on boot/reload:
    -- enemy_cruise_speed = 22.5,
    -- enemy_dive_speed = 36,
    -- enemy_attack_cooldown = 1.8,
    -- squad_speed_mult = 1.0,
    -- player_dash_velocity = 65,
    -- player_dash_cooldown = 1.2,
    -- player_dash_damage = 5,
    -- vortex_radius = 18,
    -- vortex_pull_power = 40,
    -- slowmo_scale = 0.38,
    -- camera_shake_mult = 1.0,
}

M.bool_overrides = {
    -- slowmo_enabled = true,
    -- squad_surround = true,
    -- player_invulnerable = false,
}

function M.apply()
    local count = 0
    for k, v in pairs(M.overrides) do
        if tuning.set(k, v) then
            count = count + 1
        end
    end
    for k, v in pairs(M.bool_overrides) do
        if tuning.set_bool(k, v) then
            count = count + 1
        end
    end
    tuning.apply_all()
    if count > 0 then
        print("Applied " .. tostring(count) .. " tuning override(s)")
    end
end

return M
