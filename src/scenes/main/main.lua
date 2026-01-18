local config = require "config"
local states = require "utils.states"
local inputs = require "utils.inputs"
local constants = require "scenes.main.constants"

local ISBALL = constants.ISBALL
local ISPLAYER1 = constants.ISPLAYER1
local ISPLAYER2 = constants.ISPLAYER2
local HASDRAWABLE = constants.HASDRAWABLE
local HASVELOCITY = constants.HASVELOCITY
local PLAYERSPEED = constants.PLAYERSPEED

this = {
    entities = require "scenes.main.entities",
    components = require "scenes.main.components",
    systems = require "scenes.main.systems",
    helpers = require "scenes.main.helpers"
}

return {
    load = function()
        states:reset()
        states.states["player1_point"] = 0
        states.states["player2_point"] = 0

        -- Initialize ball velocity with rng with 8 directions
        this.components.velocities["ball"] = this.helpers.init_ball_velocity()
    end,
    draw = function()
        for i, entity in pairs(this.entities) do
            for i, draw in ipairs(this.systems.draws) do
                draw(entity, this.entities, this.components, this.helpers)
            end
        end
    end,
    update = function(dt)
        for i, entity in pairs(this.entities) do
            for i, update in ipairs(this.systems.updates) do
                update(entity, this.entities, this.components, this.helpers, dt)
            end
        end
    end
}
