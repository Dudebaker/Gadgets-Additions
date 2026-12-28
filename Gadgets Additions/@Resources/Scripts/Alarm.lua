--
-- Limits of the entries (see Limits.lua for the notation)
-- Mode=Market    market skins: Market<n>Alarm, a reached target price highlights the entry
-- Mode=Sensor    HWiNFO Monitor: HWiNFOSensor<n>Warn, a reached limit turns the entry red
-- Mode=Settings  settings of the market skins: fills and stores the input fields
--
local Limits, mode, count, group, varFile
local limits, state = nil, {}

function Initialize()
	Limits = dofile(SKIN:GetVariable('@') .. 'Scripts\\Limits.lua')
	mode = SELF:GetOption('Mode', 'Market')
	group = SELF:GetOption('Group', '')
	varFile = SKIN:GetVariable('VarPath')
	count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
end

local function read(key)
	limits = {}
	for i = 1, count do
		local list = Limits.parse(SKIN:GetVariable(key:format(i), ''))
		if #list > 0 then limits[i] = list end
	end
end

local function rgb(variable, default)
	return SKIN:GetVariable(variable, default):match('^%s*(%d+%s*,%s*%d+%s*,%s*%d+)') or default
end

local function market()
	for i, list in pairs(limits) do
		local m = SKIN:GetMeasure('MeasureMarket' .. i .. 'Price')
		local price = m and tonumber((m:GetStringValue():gsub('[,%s%%]', '')))
		-- 0 = not loaded yet
		if price and price ~= 0 then
			local now = Limits.reached(list, price)
			if now ~= state[i] then
				state[i] = now
				local look = 'Fill Color 0,0,0,0 | StrokeWidth 0'
				if now then
					local color = (now == 'above') and rgb('FontColorMarketUp', '0,255,0') or rgb('FontColorMarketDown', '255,0,0')
					look = 'Fill Color ' .. color .. ',22 | StrokeWidth 1 | Stroke Color ' .. color .. ',200'
				end
				SKIN:Bang('!SetOption', 'MeterMarket' .. i .. 'Alarm', 'AlarmLook', look)
				SKIN:Bang('!UpdateMeter', 'MeterMarket' .. i .. 'Alarm')
				SKIN:Bang('!Redraw')
			end
		end
	end
end

local function sensor()
	for i, list in pairs(limits) do
		local name, raw = SKIN:GetMeasure('MeasureSensor' .. i .. 'Name'), SKIN:GetMeasure('MeasureSensor' .. i .. 'ValueCurrentRaw')
		local value = raw and tonumber(raw:GetStringValue())
		local now = nil
		if value and name and name:GetStringValue() ~= 'Not found' then now = Limits.reached(list, value) end
		-- the name gets its colour back from MeasureSensor<n>CheckExists on every update, so it is set every time
		if now then SKIN:Bang('!SetOption', 'MeterSensor' .. i .. 'Name', 'FontColor', '#HWiNFOLimitColor#') end
		if now ~= state[i] then
			state[i] = now
			SKIN:Bang('!SetOption', 'MeterSensor' .. i .. 'Value', 'FontColor', now and '#HWiNFOLimitColor#' or '#HWiNFOSensor' .. i .. 'ValueColor#')
		end
	end
end

function Update()
	if mode == 'Settings' then
		Show()
	else
		if not limits then read((mode == 'Sensor') and 'HWiNFOSensor%dWarn' or 'Market%dAlarm') end
		if mode == 'Sensor' then sensor() else market() end
	end
	return 0
end

-- Settings: writes the stored limits into the input fields
function Show()
	for i = 1, count do
		SKIN:Bang('!TextEdit:SetText', 'MeterMarket' .. i .. 'AlarmValue', Limits.show(SKIN:GetVariable('Market' .. i .. 'Alarm', '')))
	end
	SKIN:Bang('!UpdateMeter', '*')
	SKIN:Bang('!Redraw')
end

-- Settings: the typed text is handed over in a measure, so special characters cannot break the command
function Set(i, measureName)
	SKIN:Bang('!WriteKeyValue', 'Variables', 'Market' .. i .. 'Alarm', Limits.clean(SKIN:GetMeasure(measureName):GetStringValue()), varFile)
	SKIN:Bang('!RefreshGroup', group)
	SKIN:Bang('!Refresh')
end
