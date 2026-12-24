local winn = false -- if wonn or not
local smallfont
local font 
local cupid = require("cupid") -- cupid library
local WIDTH, HEIGHT = 800, 600 -- hight and width of window
local animation = {} -- png for player animation
local frametime = 0 -- counter vor frames of animation 
local notanimation = {} -- png of player 
local player = 0 -- Is player Animated or not
local picture = 0 -- slowed down timer vor animation
local time = 0 --normal timer
local speed = 200 --speed of player
local camera = 0
local function createPlatforms()
  ground = {
  {x = 0,y = 560, w = WIDTH, h = 40},
  }

  local px, py = 330, HEIGHT - 40
  for i = 1, 20 do
    local step = love.math.random(80, 125)
    if love.math.random(2) == 1 then step = -step end
    if px + step < 0 or px + step > WIDTH - 100 then step = -step end
    px = px + step
    py = py - love.math.random(70, 100)
    table.insert(ground, {x = px, y = py, w = 100, h = 20})
  end
end
local function restart()
  createPlatforms()
  time = 0
  camera = 0
  frametime = 0
  player = 0
  speed = 200
  figur.x, figur.y, figur.vy = 400, 525, 0
  winn = false
end
function love.load()
  -- Runs once when the game starts.
  cupid.input.bind("jump", {"space","up","w"})
  for i=1,6 do
      table.insert(animation, love.graphics.newImage("sprites/player" .. i .. ".png"))
  end -- preload animation
  notanimation = love.graphics.newImage("sprites/player1.png") -- preload player
  frametime = 0
  figur = {x = 400, y = 525, w = notanimation:getWidth(), h = notanimation:getHeight(), vy = 0}
  createPlatforms()
  font = love.graphics.newFont(48)
  smallfont = love.graphics.newFont(24)

end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  cupid.update(dt)
  if winn then return end

    time = time + dt

    figur.vy = figur.vy  + 900 * dt
  
    local dx = cupid.input.axis("left", "right") * speed * dt
    local solids = {}
    for _, g in ipairs(ground) do
      if figur.vy >= 0 and figur.y + figur.h <= g.y then
        table.insert(solids, g)
      end
    end
    local hit = cupid.move(figur, dx, figur.vy * dt, ground)
    for _, s in ipairs(hit.solids) do
      if s == ground[#ground] then
        winn = true
      end
    end 
    if frametime > 0 then
      frametime = frametime + dt
      speed = 0
      player  = 1
      picture = math.floor(frametime / 0.1) + 1
        if picture > #animation then
          frametime = 0
          picture = 1
          speed = 200
          player = 0
        end
    end
    if hit.down or hit.up then 
      figur.vy = 0
    end 

    if hit.down and player == 0 and cupid.input.pressed("jump", "up") then 
      figur.vy = -450
    end
     camera = math.max(camera, HEIGHT / 2 - figur.y)

    if figur.y > HEIGHT - camera then 
    restart()
    figur.y = 560 - figur.h
    frametime = 0.001
    end 
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.clear(0.55, 0.5, 0.7)
  love.graphics.push()
  love.graphics.translate(0, camera)
  for i, g in ipairs(ground) do
    if i == #ground then
        love.graphics.setColor(1, 0.8, 0)
    else love.graphics.setColor(0.25, 0.2, 0.35)
    end 
    love.graphics.rectangle("fill", g.x, g.y, g.w, g.h)
  end
  
  love.graphics.setColor(1, 1, 1)
  if player == 1 then
    love.graphics.draw(animation[picture], figur.x, figur.y)
  else love.graphics.draw(notanimation, figur.x, figur.y)
  end
  love.graphics.pop()
  love.graphics.setFont(smallfont)
  love.graphics.print(string.format("%.1f s", time), 10, 10)
  if winn then 
    love.graphics.setFont(font)
    love.graphics.printf("You won!\nR = again", 0, 200, WIDTH, "center")
  end
end

function love.keypressed(key)
  if key == "r" then
    restart()
  end
end

