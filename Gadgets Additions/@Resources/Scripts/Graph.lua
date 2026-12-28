--
-- History graph behind the values of the HWiNFO Monitor and the Usage Monitor.
-- Remembers the last values of some measures (in memory only) and draws them as a faint line with a light fill.
--
-- Options of the measure:
--   Keys     names separated by | (CPU|RAM), or Count for the numbers 1 to Count
--   Source   name of the measure, * stands for the key
--   Target   name of the shape meter, * stands for the key
--   Check    optional: name of a measure, nothing is drawn while it returns "Not found"
--   ZeroKeys keys whose scale starts at 0 (load), all others are drawn between their lowest and highest value
--   Height   height of the graph
--
local INTERVAL = 2      -- seconds between two points
local STEP = 1          -- pixels between two points
local COLOR = '107,198,250'
local keys, zero, points = {}, {}, {}
local height, last = 14, 0

local function name(option, key)
	return (SELF:GetOption(option, ''):gsub('%*', key))
end

local function draw(key, width)
	local meter = name('Target', key)
	if not SKIN:GetMeter(meter) then return end
	local pts = points[key]
	if #pts < 3 then
		SKIN:Bang('!SetOption', meter, 'Shape', 'Rectangle 0,0,0,0 | StrokeWidth 0')
		SKIN:Bang('!SetOption', meter, 'Shape2', '')
		return
	end
	local lo, hi = pts[1], pts[1]
	for _, v in ipairs(pts) do
		if v < lo then lo = v end
		if v > hi then hi = v end
	end
	if zero[key] then
		lo, hi = 0, math.max(hi, zero[key])
	else
		-- small changes of a steady value should not look like big jumps
		local span = math.max(math.abs(hi) * 0.1, 1)
		if hi - lo < span then
			local middle = (hi + lo) / 2
			local low = middle - span / 2
			if lo >= 0 and low < 0 then low = 0 end
			lo, hi = low, low + span
		end
	end
	if hi <= lo then hi = lo + 1 end
	local path, x0 = {}, width - (#pts - 1) * STEP
	for n, v in ipairs(pts) do
		path[n] = string.format('%s%.1f,%.1f', n > 1 and 'LineTo ' or '', x0 + (n - 1) * STEP, 1 + (1 - (v - lo) / (hi - lo)) * (height - 2))
	end
	local line = table.concat(path, ' | ')
	SKIN:Bang('!SetOption', meter, 'Line', line)
	SKIN:Bang('!SetOption', meter, 'Area', string.format('%s | LineTo %.1f,%d | LineTo %.1f,%d | ClosePath 1', line, width, height, x0, height))
	SKIN:Bang('!SetOption', meter, 'Shape', 'Path Area | StrokeWidth 0 | Fill Color ' .. COLOR .. ',26')
	SKIN:Bang('!SetOption', meter, 'Shape2', 'Path Line | StrokeWidth 1 | Stroke Color ' .. COLOR .. ',95 | Fill Color 0,0,0,0 | StrokeLineJoin Round')
end

function Initialize()
	local list = SELF:GetOption('Keys', '')
	if list == '' then
		for n = 1, SELF:GetNumberOption('Count', 0) do keys[#keys + 1] = tostring(n) end
	else
		for key in list:gmatch('[^|%s]+') do keys[#keys + 1] = key end
	end
	-- key:smallest top value of the scale
	for key, top in SELF:GetOption('ZeroKeys', ''):gmatch('([^|%s:]+):([%d.]+)') do zero[key] = tonumber(top) end
	for _, key in ipairs(keys) do points[key] = {} end
	height = SELF:GetNumberOption('Height', 14)
end

function Update()
	if SKIN:GetVariable('ShowGraph', '1') ~= '1' then return 0 end
	local now = os.time()
	if now - last < INTERVAL then return 0 end
	last = now
	local width = (tonumber(SKIN:ReplaceVariables('#Width#')) or 160) - 20
	local most = math.floor(width / STEP) + 1
	for _, key in ipairs(keys) do
		local measure, check = SKIN:GetMeasure(name('Source', key)), SKIN:GetMeasure(name('Check', key))
		local value = measure and measure:GetValue()
		if check and check:GetStringValue() == 'Not found' then value = nil end
		local pts = points[key]
		if value and value == value then
			pts[#pts + 1] = value
			while #pts > most do table.remove(pts, 1) end
		elseif #pts > 0 then
			points[key] = {}
		end
		draw(key, width)
	end
	SKIN:Bang('!UpdateMeterGroup', 'Graph')
	SKIN:Bang('!Redraw')
	return 0
end
