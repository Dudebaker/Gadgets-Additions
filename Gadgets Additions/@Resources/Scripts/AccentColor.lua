--
-- Style "Solid Accent": the texts and icons of the skins are light, so a bright Windows accent colour
-- is darkened (same hue) until they can be read. Dark accent colours stay as they are.
--
local MAX = 80  -- highest brightness (0 - 255) of the background

function Readable(color)
	local r, g, b = tostring(color):match('^%s*(%d+)%s*,%s*(%d+)%s*,%s*(%d+)')
	if not r then return '0,0,0' end
	local brightness = 0.299 * r + 0.587 * g + 0.114 * b
	local f = math.min(1, MAX / math.max(1, brightness))
	return string.format('%d,%d,%d', r * f + 0.5, g * f + 0.5, b * f + 0.5)
end
