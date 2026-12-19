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
	myGrid:changePixelType(20, 20, "sand")
end

function love.draw()
	myGrid:draw()
end
