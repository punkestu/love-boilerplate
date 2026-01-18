return {
    init_ball_velocity = function()
        local speed = 200
        local directions = {{
            x = speed,
            y = speed
        }, {
            x = speed,
            y = -speed
        }, {
            x = -speed,
            y = speed
        }, {
            x = -speed,
            y = -speed
        }, {
            x = speed,
            y = 0
        }, {
            x = -speed,
            y = 0
        }}
        math.randomseed(os.time())
        return directions[math.random(#directions)]
    end
}
