--
-- Histogram Analyzer: remembers the level of the left and right channel and draws both
-- histories as closed paths (left channel above the centre line, right channel below).
--
local left, right, count = {}, {}, 0
local x0, x1, mid, half, step

function Initialize()
	x0 = tonumber(SELF:GetOption('X0', '7'))
	x1 = tonumber(SELF:GetOption('X1', '149'))
	mid = tonumber(SELF:GetOption('Mid', '33'))
	half = tonumber(SELF:GetOption('Half', '24'))
	step = tonumber(SELF:GetOption('Step', '2'))
	count = math.floor((x1 - x0) / step) + 1
	for i = 1, count do left[i], right[i] = 0, 0 end
end

local function path(values, sign)
	local out = { x0 .. ',' .. mid }
	for i = 1, count do
		out[#out + 1] = string.format('LineTo %d,%.1f', x0 + (i - 1) * step, mid - sign * values[i] * half)
	end
	out[#out + 1] = 'LineTo ' .. x1 .. ',' .. mid
	out[#out + 1] = 'ClosePath 1'
	return table.concat(out, ' | ')
end

local function clamp(v)
	if v < 0 then return 0 elseif v > 1 then return 1 end
	return v
end

-- Colour of a level: green up to yellow at 60 %, then to red at 100 %
local function colour(v)
	return string.format('%d,%d,0,255', clamp(v / 0.6) * 255, clamp((1 - v) / 0.4) * 255)
end

-- The gradient spans the height of the wave, which is the highest value of the history
local function gradient(values)
	local top = 0
	for i = 1, count do
		if values[i] > top then top = values[i] end
	end
	local stops = {}
	for i = 0, 4 do
		stops[#stops + 1] = colour(top * i / 4) .. ' ; ' .. string.format('%.2f', i / 4)
	end
	return table.concat(stops, ' | ')
end

function Update()
	table.remove(left, 1)
	table.remove(right, 1)
	left[count] = clamp(SKIN:GetMeasure('MeasureAudioLevelLeft'):GetValue())
	right[count] = clamp(SKIN:GetMeasure('MeasureAudioLevelRight'):GetValue())
	SKIN:Bang('!SetOption', 'MeterWaveLeft', 'Wave', path(left, 1))
	SKIN:Bang('!SetOption', 'MeterWaveRight', 'Wave', path(right, -1))
	SKIN:Bang('!SetOption', 'MeterWaveLeft', 'Fade', '90 | ' .. gradient(left))
	SKIN:Bang('!SetOption', 'MeterWaveRight', 'Fade', '270 | ' .. gradient(right))
	SKIN:Bang('!UpdateMeterGroup', 'Wave')
	return 0
end
