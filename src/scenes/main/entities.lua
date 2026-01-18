-- flags = [is_ball, is_player1, is_player2, has_drawable, has_velocity]

return {{
    id = "player1",
    flags = {false, true, false, true, true} -- the first player
}, {
    id = "player2",
    flags = {false, false, true, true, true} -- the second player
}, {
    id = "ball",
    flags = {true, false, false, true, true} -- the ball
}}
