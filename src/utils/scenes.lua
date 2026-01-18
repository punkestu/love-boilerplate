scenes = {
    current_scene = nil,
    set_scene = function(self, scene)
        self.current_scene = scene
        if self.current_scene.load then
            self.current_scene:load()
        end
    end,
}

return scenes