local cupid = require("cupid")
playerframes = {}
time = 0
speed = 200
function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300
  for i=1,6 do
      table.insert(playerframes, love.graphics.newImage("sprites/player" .. i .. ".png"))
  end
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  time = time + dt
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
  if love.keyboard.isDown("up") then y = y - speed * dt end
  if love.keyboard.isDown("down") then y = y + speed * dt end
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.clear(0.55, 0.5, 0.7)
  love.graphics.setColor( 0.25, 0.2, 0.35)
  love.graphics.draw(playerframes[math.floor(time)])
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
