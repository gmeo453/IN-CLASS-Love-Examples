--load function
function love.load()
    --set my background color to blue
    love.graphics.setBackgroundColor(0.3, 0.5, 0.7)

--empty bullet table (object)
bullets = {}    
bulletSpeed = 300

-- player object with x and y width and height
player = {x = 250, y = 250, width = 15, height = 15}

--create monster
monster = {x = 500, y = 500, width = 15, height = 15}


--getting randomness ready
math.randomseed(os.time())
end

-- update function
function love.update(dt)

    --looping through bullets object
    for i,v in ipairs(bullets) do
        --moving the bullets
        v.x = v.x + (v.dx * dt)
        v.y = v.y + (v.dy * dt)
        --checking to see if the x and y of the bullet is within the x and y of the monster
        if v.x >= monster.x and v.x <= (monster.x + monster.width) and v.y >= monster.y and v.y <= (monster.y + monster.height) then
            -- monster has been hit
        monster.x = math.random(0,600)
        monster.y = math.random(0,600)
        end
    end

    --player movement
    -- d is right, positive
    if love.keyboard.isDown("d") then
        player.x = player.x + 50 * dt
    end
    -- a is left, negative
        if love.keyboard.isDown("a") then
        player.x = player.x - 50 * dt
    end
    -- w is up, negative
        if love.keyboard.isDown("w") then
        player.y = player.y - 50 * dt
    end
    -- s is down, negative
        if love.keyboard.isDown("s") then
        player.y = player.y + 50 * dt
    end

end 

--draw function
function love.draw()
    --set color to white
    love.graphics.setColor(1,1,1)
    --create player as rectangle
    love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)

    love.graphics.setColor(0.3, 1, 0.2)
    love.graphics.rectangle("fill", monster.x, monster.y, monster.width, monster.height)


    --set color to grey 
    love.graphics.setColor(1, 0.5, 0.5)
    --draw bullets
    -- use a for loop for multiple bullets
    --circle needs x value and y value and radius
    for i,v in ipairs (bullets) do
    love.graphics.circle("fill", v.x, v.y, 3)
    end

end

-- mouse pressed function, parameters are x position of the mouse, and which button is pressed
function love.mousepressed(x, y, button)
    --did we left click?
    if button == 1 then
        --variables for the starting position of our bullets, starting at the middle of the player
        local startX = player.x + player.width / 2
        local startY = player.y + player.height /2
        --Local variables to save mouse x and y position
        local mouseX = x
        local mouseY = y 

        --calculating the angle
        local angle = math.atan2((mouseY - startY), (mouseX - startX))

        local bulletDx = bulletSpeed * math.cos(angle)
        local bulletDy = bulletSpeed * math.sin(angle)

        --Actually creating the bullets (only when we click the mouse)
        table.insert(bullets, {x = startX, y = startY, dx = bulletDx, dy = bulletDy})
    end
end