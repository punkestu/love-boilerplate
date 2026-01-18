local config = require "config"

return {
    drawables = {
        player1 = {
            x = 10,
            y = config.window.height / 2 - 20,
            width = 10,
            height = 40
        },
        player2 = {
            x = config.window.width - 20,
            y = config.window.height / 2 - 20,
            width = 10,
            height = 40
        },
        ball = {
            x = config.window.width / 2 - 5,
            y = config.window.height / 2 - 5,
            width = 10,
            height = 10
        }
    },
    velocities = {
        ball = {
            x = 0,
            y = 0
        },
        player1 = {
            x = 0,
            y = 0
        },
        player2 = {
            x = 0,
            y = 0
        }
    }
}
