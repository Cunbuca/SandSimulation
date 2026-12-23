function dump(o)
   if type(o) == 'table' then
      local s = '{ '
      for k,v in pairs(o) do
         if type(k) ~= 'number' then k = '"'..k..'"' end
         s = s .. '['..k..'] = ' .. dump(v) .. ','
      end
      return s .. '} '
   else
      return tostring(o)
   end
end

function round(num, decimalPlaces)
    local mult = 10^(decimalPlaces or 0)
    return math.floor(num * mult + 0.5) / mult
end


local grid = {}
grid.__index = grid

--Constructor function
function grid:new(height, width, pixelSize)
    local gridClass = setmetatable({}, self)
    gridClass.pixelSize = pixelSize
    gridClass.height = height
    gridClass.width = width
    gridClass.pixels = {}
    gridClass.column = round(width / pixelSize)
    gridClass.row = round(height / pixelSize)
    gridClass.invert = true

    for iRow=1, gridClass.row, 1 do
        table.insert(gridClass.pixels, {})
        for iColumn=1, gridClass.column, 1 do
            if iRow == 1 or iRow == gridClass.row or iColumn == 1 or iColumn == gridClass.column then
                table.insert(gridClass.pixels[iRow], {type = "bedRock", color = "white"})
            else        
                table.insert(gridClass.pixels[iRow], {type = "blank", color = "none"})
            end
        end
    end

    return gridClass
end

function grid:draw(mouseX, mouseY)
    for keyRows, rows in ipairs(self.pixels) do 
        for keyPixels, pixels in ipairs(rows) do 
            if pixels.type == "sand" then
                love.graphics.setColor(love.math.colorFromBytes(203,189,147, 255))
            elseif pixels.type == "bedRock" then
                love.graphics.setColor(love.math.colorFromBytes(255,255,255, 255))
            else
                love.graphics.setColor(love.math.colorFromBytes(0,0,0,255))
            end
            love.graphics.rectangle("fill", (keyRows-1)*self.pixelSize, (keyPixels-1)*self.pixelSize, self.pixelSize, self.pixelSize)
        end
    end
    mouseX = mouseX+self.pixelSize/2
    mouseY = mouseY+self.pixelSize/2
    mouseX = round(mouseX/self.pixelSize)
    mouseY = round(mouseY/self.pixelSize)
    if mouseX<self.row and mouseY<self.column and mouseX>0 and mouseY>0 then
        if self.pixels[mouseX][mouseY].type ~= "bedRock" then
            love.graphics.setColor(100,100,100)
            love.graphics.rectangle("line", mouseX*self.pixelSize-self.pixelSize, mouseY*self.pixelSize-self.pixelSize, self.pixelSize, self.pixelSize)
        end
    end
end

function grid:changePixelType(x, y, pixelType)
    x = x+self.pixelSize/2
    y = y+self.pixelSize/2
    x = round(x/self.pixelSize)
    y = round(y/self.pixelSize)
    if x<self.row and y<self.column and x>0 and y>0 then
        if self.pixels[x][y].type ~= "bedRock" then
            self.pixels[x][y].type = pixelType
        end
    end
end

function grid:update()
    self.invert = not self.invert
    local start, final, iterator = self.row-1, 2, -1
    if self.invert then
        start, final, iterator = 2, self.row-1, 1
    end
    for keyY=self.column-2, 1, -1 do 
        for keyX=start, final, iterator do 
            if self.pixels[keyX][keyY].type == "sand" then
                if self.pixels[keyX][keyY+1].type == "sand" then
                    if self.pixels[keyX-1][keyY+1].type == "blank" then
                        self.pixels[keyX][keyY].type = "blank" 
                        self.pixels[keyX-1][keyY+1].type = "sand"
                    elseif self.pixels[keyX+1][keyY+1].type == "blank" then
                        self.pixels[keyX][keyY].type = "blank" 
                        self.pixels[keyX+1][keyY+1].type = "sand"                     
                    end
                elseif self.pixels[keyX][keyY+1].type == "blank" then
                    self.pixels[keyX][keyY].type = "blank" 
                    self.pixels[keyX][keyY+1].type = "sand" 
                end
            end
        end
    end
end

return grid