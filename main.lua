local cupid = require("cupid") -- cupid library
local WIDTH, HEIGHT = 800, 600 -- hight and width of window
local ground = {
  {x = 0,y = 560, w = WIDTH, h = 40}
} --ground box
local animation = {} -- png for player animation
local frametime = 0 -- counter vor frames of animation 
local notanimation = {} -- png of player 
local player = 0 -- Is player Animated or not
local picture = 0 -- slowed down timer vor animation
local time = 0 --normal timer
local speed = 200 --speed of player
function love.load()
  -- Runs once when the game starts.
  cupid.input.bind("jump", {"space","up","w"})
  for i=1,6 do
      table.insert(animation, love.graphics.newImage("sprites/player" .. i .. ".png"))
  end -- preload animation
  notanimation = love.graphics.newImage("sprites/player1.png") -- preload player
  frametime = 0
figur = {x = 400, y = 300, w = notanimation:getWidth(), h = notanimation:getHeight(), vy = 0}
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  cupid.update(dt)
  if love.keyboard.isDown("e") or frametime > 0 then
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
  time = time + dt

  figur.vy = figur.vy  + 900 * dt
  
  local dx = cupid.input.axis("left", "right") * speed * dt
  local hit = cupid.move(figur, dx, figur.vy * dt, ground)
  if hit.down or hit.up then 
    figur.vy = 0
  end 

  if hit.down and cupid.input.pressed("jump", "up") then 
    figur.vy = -450
  end
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.clear(0.55, 0.5, 0.7)
  love.graphics.setColor( 0.25, 0.2, 0.35)
  for _, ground in ipairs(ground) do
    love.graphics.rectangle("fill", ground.x, ground.y, ground.w, ground.h)
  end
  love.graphics.setColor(1, 1, 1)
  if player == 1 then
    love.graphics.draw(animation[picture], figur.x, figur.y)
  else love.graphics.draw(notanimation, figur.x, figur.y)
  end
  love.graphics.print(speed)
end

