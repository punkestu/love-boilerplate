local constants = require "scenes.main.constants"

local ISBALL = constants.ISBALL
local ISPLAYER1 = constants.ISPLAYER1
local ISPLAYER2 = constants.ISPLAYER2
local HASDRAWABLE = constants.HASDRAWABLE
local HASVELOCITY = constants.HASVELOCITY
local PLAYERSPEED = constants.PLAYERSPEED

return {
    updates = { -- Handle player1 movement
    function(entity, entities, components, helpers, dt)
        if not entity.flags[ISPLAYER1] or not entity.flags[HASVELOCITY] then
            return
        end

        local velocity = components.velocities[entity.id]
        local power = 0

        if inputs.is_pressed("w") then
            power = power - PLAYERSPEED
        end
        if inputs.is_pressed("s") then
            power = power + PLAYERSPEED
        end

        velocity.y = power
    end, -- Handle player2 movement
    function(entity, entities, components, helpers, dt)
        if not entity.flags[ISPLAYER2] or not entity.flags[HASVELOCITY] then
            return
        end

        local velocity = components.velocities[entity.id]
        local power = 0

        if inputs.is_pressed("up") then
            power = power - PLAYERSPEED
        end
        if inputs.is_pressed("down") then
            power = power + PLAYERSPEED
        end
        velocity.y = power
    end, -- Move entities based on their velocities
    function(entity, entities, components, helpers, dt)
        if not entity.flags[HASDRAWABLE] or not entity.flags[HASVELOCITY] then
            return
        end
        local drawable = components.drawables[entity.id]
        local velocity = components.velocities[entity.id] or {
            x = 0,
            y = 0
        }

        drawable.x = drawable.x + velocity.x * dt
        drawable.y = drawable.y + velocity.y * dt

        -- if x >= window width or x <= 0 hold the position within bounds
        if drawable.x <= 0 then
            drawable.x = 0
        elseif drawable.x + drawable.width >= config.window.width then
            drawable.x = config.window.width - drawable.width
        end

        if drawable.y <= 0 then
            drawable.y = 0
        elseif drawable.y + drawable.height >= config.window.height then
            drawable.y = config.window.height - drawable.height
        end
    end, -- check for ball collision with anything
    function(entity, entities, components, helpers, dt)
        if not entity.flags[ISBALL] then
            return
        end

        local drawable = components.drawables[entity.id]

        if drawable.y <= 0 or drawable.y + drawable.height >= config.window.height then
            local velocity = components.velocities[entity.id]
            velocity.y = -velocity.y
        end

        for i, other_entity in pairs(entities) do
            if not other_entity.flags[HASDRAWABLE] or
                (not other_entity.flags[ISPLAYER1] and not other_entity.flags[ISPLAYER2]) then
                -- do nothing
            else
                local other_drawable = components.drawables[other_entity.id]
                if not (drawable.x > other_drawable.x + other_drawable.width or drawable.x + drawable.width <
                    other_drawable.x or drawable.y > other_drawable.y + other_drawable.height or drawable.y +
                    drawable.height < other_drawable.y) then
                    -- collision detected, reverse x velocity
                    local velocity = components.velocities[entity.id]
                    velocity.x = -velocity.x

                    -- Slightly adjust y velocity based on where it hit the paddle
                    local paddle_center = other_drawable.y + other_drawable.height / 2
                    local ball_center = drawable.y + drawable.height / 2
                    local offset = ball_center - paddle_center
                    velocity.y = velocity.y + offset * 5 -- tweak factor
                end
            end
        end
    end, -- Check for scoring
    function(entity, entities, components, helpers, dt)
        if not entity.flags[ISBALL] then
            return
        end

        local drawable = components.drawables[entity.id]
        local velocity = components.velocities[entity.id]

        if drawable.x <= 0 then
            states.states["player2_point"] = states.states["player2_point"] + 1
            -- Reset ball position
            drawable.x = config.window.width / 2 - drawable.width / 2
            drawable.y = config.window.height / 2 - drawable.height / 2

            local new_velocity = helpers.init_ball_velocity()
            velocity.x = new_velocity.x
            velocity.y = new_velocity.y
        elseif drawable.x + drawable.width >= config.window.width then
            states.states["player1_point"] = states.states["player1_point"] + 1
            -- Reset ball position
            drawable.x = config.window.width / 2 - drawable.width / 2
            drawable.y = config.window.height / 2 - drawable.height / 2

            local new_velocity = helpers.init_ball_velocity()
            velocity.x = new_velocity.x
            velocity.y = new_velocity.y
        end
    end, -- Gradually increase ball speed over time
    function(entity, entities, components, helpers, dt)
        if not entity.flags[ISBALL] or not entity.flags[HASVELOCITY] then
            return
        end

        local velocity = components.velocities[entity.id]
        local speed_increase_percentage = 0.01 -- 1% speed increase per second

        velocity.x = velocity.x * (1 + speed_increase_percentage * dt)
        velocity.y = velocity.y * (1 + speed_increase_percentage * dt)
    end},
    draws = { -- Draw all drawables
    function(entity, entities, components, helpers)
        if not entity.flags[HASDRAWABLE] then
            return
        end

        local drawable = components.drawables[entity.id]
        love.graphics.rectangle("fill", drawable.x, drawable.y, drawable.width, drawable.height)
    end, -- Draw the scores and other HUD elements
    function(_1, _2, _3, _4)
        love.graphics.print("Player 1: " .. states.states["player1_point"], 10, 10)
        love.graphics.print("Player 2: " .. states.states["player2_point"], config.window.width - 100, 10)
        love.graphics.print("Press W/S for Player 1, Up/Down for Player 2", config.window.width / 2 - 100,
            config.window.height - 30)
    end}
}
