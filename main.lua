function round(num, decimalPlaces)
    local mult = 10^(decimalPlaces or 0)
    return math.floor(num * mult + 0.5) / mult
end

--[[
	pixelTypes:
		air;
		sand;
		bedRock;
		water. in a future
]]

local grid = require("Classes.grid")
local window = {
	height = 0,
	width = 0
}

love.graphics.setBackgroundColor(0.2, 0.3, 0.9)

function updateWindow()
	window.height = love.graphics.getHeight()
	window.width = love.graphics.getWidth()
end

local myGrid = grid:new(love.graphics.getWidth(), love.graphics.getHeight(), 5)

function love.update(dt)
	updateWindow()
	chekInputs()
end

function love.draw()
	myGrid:draw()
end

function chekInputs()
	if love.mouse.isDown(1) then
		myGrid:changePixelType(round(love.mouse.getX()/5), round(love.mouse.getY()/5), "sand")
	elseif love.mouse.isDown(2) then
		myGrid:update()
	end
end
