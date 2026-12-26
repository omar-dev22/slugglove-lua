-- Experimental Lua enemy AI template (physics-only steering via LuaEnemyContext).
-- Never teleports enemies; uses ctx:steer_toward / ctx:set_velocity directly on the _Physics Rigidbody.

local orbit_angles = {}

function orbit_and_swoop(ctx, dt)
    local id = ctx.id
    local angle = (orbit_angles[id] or ((id % 360) * 0.01745)) + dt * 1.1
    orbit_angles[id] = angle

    local dist = ctx.dist
    local cruise = math.max(14, tuning.get("enemy_cruise_speed"))
    local dive = math.max(24, tuning.get("enemy_dive_speed"))

    if dist > 18 and dist < 42 then
        -- Swoop toward player
        ctx:enter_state("DiveBomb")
        ctx:steer_toward(ctx.tx, ctx.ty + 1.5, ctx.tz, dive, 4.5)
    else
        -- Orbit high around player
        local radius = 26
        local ox = ctx.tx + math.cos(angle) * radius
        local oz = ctx.tz + math.sin(angle) * radius
        local oy = ctx.ty + 8.0 + math.sin(angle * 2.0) * 2.5
        ctx:enter_state("CombatOrbit")
        ctx:steer_toward(ox, oy, oz, cruise, 3.5)
    end
end
