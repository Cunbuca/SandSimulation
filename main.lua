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
local titleTimer = 0
local window = {
	height = 0,
	width = 0
}

function updateWindow()
	window.height = love.graphics.getHeight()
	window.width = love.graphics.getWidth()
end

local myGrid = grid:new(love.graphics.getWidth(), love.graphics.getHeight(), 4)

function love.update(dt)
	titleTimer = titleTimer + dt
    if titleTimer >= 1/5 then
        titleTimer = 0
        love.window.setTitle("sandGame - "..love.timer.getFPS().." FPS")
    end
	updateWindow()
	myGrid:update()
	---------
	local pencilSize = 5
	print("1: "..pencilSize.." "..pencilSize*2)
	for keyX=-pencilSize/2, pencilSize/2-1, 1 do
		print("2: "..keyX)
		myGrid:changePixelType((window.width/2)+(keyX*myGrid.pixelSize), myGrid.pixelSize, "sand")
	end
	----------
	chekInputs()
end

function love.draw()
	myGrid:draw(love.mouse.getX(), love.mouse.getY())
end

function chekInputs()
	local pencilSize = 5
	pencilSize = pencilSize-1
	if love.mouse.isDown(1) then
		for keyY=pencilSize, -pencilSize, -1 do
			for keyX=pencilSize, -pencilSize, -1 do
				myGrid:changePixelType(love.mouse.getX()+(myGrid.pixelSize*keyX), love.mouse.getY()+(myGrid.pixelSize*keyY), "sand")
			end
		end
	end
	if love.mouse.isDown(2) then 
		for keyY=pencilSize, -pencilSize, -1 do
			for keyX=pencilSize, -pencilSize, -1 do
				myGrid:changePixelType(love.mouse.getX()+myGrid.pixelSize*keyX, love.mouse.getY()+myGrid.pixelSize*keyY, "blank")
			end
		end
	end
end
