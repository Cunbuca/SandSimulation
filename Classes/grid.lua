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
    for iRow=1, gridClass.row, 1 do
        table.insert(gridClass.pixels, {})
        for iColumn=1, gridClass.column, 1 do
            table.insert(gridClass.pixels[iRow], {type = "blank", color = "none"})
        end
    end

    return gridClass
end

function grid:draw()
    for keyRows, rows in ipairs(self.pixels) do 
        for keyPixels, pixels in ipairs(rows) do 
            if pixels.type == "sand" then
                love.graphics.setColor(love.math.colorFromBytes(203,189,147, 255))
            else
                love.graphics.setColor(love.math.colorFromBytes(0,0,0,255))
            end
            love.graphics.rectangle("fill", (keyRows-1)*self.pixelSize, (keyPixels-1)*self.pixelSize, self.pixelSize, self.pixelSize)
        end
    end
end

function grid:changePixelType(x, y, pixelType)
    self.pixels[1][1].type = "sand"
end

return grid