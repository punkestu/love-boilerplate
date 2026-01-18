config = require "config"
scenes = require "utils.scenes"
inputs = require "utils.inputs"

function love.load()
    love.window.setMode(config.window.width, config.window.height)
    love.window.setTitle(config.window.title)
    -- Set the initial scene here, e.g., scenes:set_scene(require "scenes.main.main")
    scenes:set_scene(require "scenes.main.main")
end

function love.update(dt)
    if scenes.current_scene and scenes.current_scene.update then
        scenes.current_scene.update(dt)
    end
end

function love.draw()
    if scenes.current_scene and scenes.current_scene.draw then
        scenes.current_scene.draw()
    end
end

function love.keypressed(key)
    -- only on debug mode
    if config.debug and not config.isBrowser and key == "escape" then
        love.event.quit()
    end

    inputs.states[key] = {
        time = love.timer.getTime(),
        state = "pressed"
    }
end

function love.keyreleased(key)
    inputs.states[key] = {
        time = love.timer.getTime(),
        state = "released"
    }
end