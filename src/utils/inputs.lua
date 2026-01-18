inputs = {
    states = {},
    is_pressed = function(key)
        local key_state = inputs.states[key]
        return key_state and key_state.state == "pressed"
    end,
    just_pressed = function(key)
        local key_state = inputs.states[key]
        if not key_state then
            return false
        end
        local current_time = love.timer.getTime()
        return key_state.state == "pressed" and (current_time - key_state.time) < 0.2
    end,
    just_released = function(key)
        local key_state = inputs.states[key]
        if not key_state then
            return false
        end
        local current_time = love.timer.getTime()
        return key_state.state == "released" and (current_time - key_state.time) < 0.2
    end,
    is_held = function(key, hold_time)
        local key_state = inputs.states[key]
        if key_state and key_state.state == "pressed" then
            local current_time = love.timer.getTime()
            return (current_time - key_state.time) >= hold_time
        end
        return false
    end
}

return inputs