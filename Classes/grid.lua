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

local grid = {}
grid.__index = grid

--Constructor function
function grid:new(height, width, pixelSize)
    local gridClass = setmetatable({}, self)
    gridClass.pixelSize = pixelSize
    gridClass.height = height
    gridClass.width = width
    gridClass.pixels = {}
    gridClass.column = width / pixelSize
    gridClass.row = height / pixelSize
    for iRow=1, gridClass.row-1, 1 do
        table.insert(gridClass.pixels, {})
        table.insert(gridClass.pixels[iRow], {type = "bedRock", color = "gray"})
        for iColumn=1, gridClass.column-1, 1 do
            table.insert(gridClass.pixels[iRow], {type = "blank", color = "none", next = "none"})
        end
        table.insert(gridClass.pixels[iRow], {type = "bedRock", color = "gray"})
    end
    return gridClass
end

function grid:draw()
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
end

function grid:changePixelType(x, y, pixelType)
    if x<self.row-1 and y<self.column and x>0 and y>0 then
        if self.pixels[x][y].type == "bedRock" then
        else
            self.pixels[x][y].next = pixelType
        end
    end
end

function grid:update()
    for keyX, rows in ipairs(self.pixels) do 
        for keyY, pixels in ipairs(rows) do
            if pixels.next == "sand" then
                self.pixels[keyX][keyY].type = "sand"
            elseif pixels.next == "blank" then
                self.pixels[keyX][keyY].type = "blank"
            end
        end
    end

    for keyX, rows in ipairs(self.pixels) do 
        for keyY, pixels in ipairs(rows) do 
            if pixels.type == "sand" then
                if self.pixels[keyX][keyY+1].type == "blank" then
                    self.pixels[keyX][keyY].next = "blank"
                    self.pixels[keyX][keyY+1].next = "sand"
                elseif self.pixels[keyX][keyY+1].type == "bedRock" then
                    self.pixels[keyX][keyY].type = "sand"
                else
                    local bottomLeft = false
                    local bottomRight = false
                    if self.pixels[keyX-1][keyY+1].type == "blank" then
                        bottomLeft = true
                    end
                    if self.pixels[keyX+1][keyY+1].type == "blank" then
                        bottomRight = true    
                    end
                    if bottomLeft and bottomRight then
                        if math.random(2) == 1 then
                            self.pixels[keyX][keyY].next = "blank"
                            self.pixels[keyX-1][keyY+1].next = "sand"
                        else
                            self.pixels[keyX][keyY].next = "blank"
                            self.pixels[keyX+1][keyY+1].next = "sand"
                        end
                    elseif bottomLeft then
                        self.pixels[keyX][keyY].next = "blank"
                        self.pixels[keyX-1][keyY+1].next = "sand"
                    elseif bottomRight then
                        self.pixels[keyX][keyY].next = "blank"
                        self.pixels[keyX+1][keyY+1].next = "sand"
                    end
                end
            end
        end
    end
end

return grid