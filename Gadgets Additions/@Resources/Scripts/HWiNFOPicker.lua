--
-- Sensor picker for the HWiNFO Monitor: lists the sensors HWiNFO shares in the registry
-- and assigns one of them to an entry of the skin with a click.
--
local ROWS = 12
local sensors, byIndex = {}, {}
local slot, page = 1, 1
local varFile, mainConfig

local function trim(s) return (s:gsub('^%s*(.-)%s*$', '%1')) end

-- Keeps Rainmeter from reading sensor names like "CPU [#0]" as variables
local function plain(s) return (s:gsub('%[', '('):gsub('%]', ')'):gsub('#', 'No. '):gsub('"', "'")) end

local function count() return math.max(1, tonumber(SKIN:GetVariable('CountSection1', '1')) or 1) end
local function pages() return math.max(1, math.ceil(#sensors / ROWS)) end
local function var(key) return SKIN:GetVariable('HWinfoSensor' .. slot .. key, '') end

local function write(key, value)
	SKIN:Bang('!WriteKeyValue', 'Variables', 'HWinfoSensor' .. slot .. key, value, varFile)
	SKIN:Bang('!SetVariable', 'HWinfoSensor' .. slot .. key, value)
	SKIN:Bang('!Refresh', mainConfig)
end

function Initialize()
	varFile = SKIN:GetVariable('VarPathSensors')
	mainConfig = SKIN:GetVariable('ROOTCONFIG') .. '\\HWiNFO Monitor'
end

function Paint()
	local n = count()
	if slot > n then slot = n end
	if page > pages() then page = pages() end
	local current = tonumber(var('Index'))
	local cur = current and byIndex[current]

	SKIN:Bang('!SetOption', 'MeterSlotText', 'Text', SKIN:GetVariable('LANG_HWINFOMONITOR_PICKER_ENTRY', 'Entry') .. ' ' .. slot .. ' / ' .. n)
	SKIN:Bang('!SetOption', 'MeterSlotCurrent', 'Text', 'Index ' .. (current or '-') .. ': '
		.. (cur and plain(cur.label) or SKIN:GetVariable('LANG_HWINFOMONITOR_INDEX_MISSING', 'missing')))
	SKIN:Bang('!SetOption', 'MeterSlotCurrent', 'FontColor', cur and '#FontColorValueDefault#' or '255,90,90,255')
	SKIN:Bang('!SetOption', 'MeterNameValue', 'PlaceholderText', cur and plain(cur.label) or '')
	SKIN:Bang('!TextEdit:SetText', 'MeterNameValue', plain(var('Name')))
	SKIN:Bang('!SetOption', 'MeterDecimalsValue', 'Text', tostring(tonumber(var('Decimals')) or 0))

	for r = 1, ROWS do
		local s = sensors[(page - 1) * ROWS + r]
		local hide = s and '0' or '1'
		for _, m in ipairs({ 'MeterRow' .. r, 'MeterRow' .. r .. 'Text', 'MeterRow' .. r .. 'Value' }) do
			SKIN:Bang('!SetOption', m, 'Hidden', hide)
		end
		if s then
			local chosen = (s.index == current)
			SKIN:Bang('!SetOption', 'MeterRow' .. r .. 'Text', 'Text', s.index .. '   ' .. plain(s.label) .. '  -  ' .. plain(s.sensor))
			SKIN:Bang('!SetOption', 'MeterRow' .. r .. 'Value', 'Text', plain(s.value))
			SKIN:Bang('!SetOption', 'MeterRow' .. r .. 'Text', 'FontColor', chosen and '#FontColorNameDefault#' or '255,255,255,255')
			SKIN:Bang('!SetOption', 'MeterRow' .. r, 'SolidColor', chosen and '255,255,255,24' or '0,0,0,1')
		end
	end

	SKIN:Bang('!SetOption', 'MeterPageText', 'Text', SKIN:GetVariable('LANG_HWINFOMONITOR_PICKER_PAGE', 'Page') .. ' ' .. page .. ' / ' .. pages())
	SKIN:Bang('!SetOption', 'MeterEmpty', 'Hidden', (#sensors == 0) and '0' or '1')
	SKIN:Bang('!UpdateMeter', '*')
	SKIN:Bang('!Redraw')
end

-- Called when the registry query has finished
function Parse(measureName)
	local raw = SKIN:GetMeasure(measureName):GetStringValue() or ''
	local first = (#sensors == 0)
	sensors, byIndex = {}, {}
	local pattern = '    Sensor(%d-)    .-    (.-)\n    .-    .-    (.-)\n    .-    .-    (.-)\n    .-    .-    (.-)\n'
	for index, sensor, label, value in raw:gmatch(pattern) do
		local s = { index = tonumber(index), sensor = trim(sensor), label = trim(label), value = trim(value) }
		if s.index then
			sensors[#sensors + 1] = s
			byIndex[s.index] = s
		end
	end
	table.sort(sensors, function(a, b) return a.index < b.index end)
	if first then ShowCurrent() else Paint() end
end

-- Jumps to the page that holds the sensor of the current entry
function ShowCurrent()
	local current = tonumber(var('Index'))
	for i, s in ipairs(sensors) do
		if s.index == current then page = math.ceil(i / ROWS) end
	end
	Paint()
end

function Slot(d)
	local n = count()
	slot = slot + d
	if slot < 1 then slot = n elseif slot > n then slot = 1 end
	ShowCurrent()
end

function Page(d)
	page = page + d
	if page < 1 then page = pages() elseif page > pages() then page = 1 end
	Paint()
end

function Pick(r)
	local s = sensors[(page - 1) * ROWS + r]
	if not s then return end
	write('Index', tostring(s.index))
	Paint()
end

function Decimals(d)
	local v = math.max(0, math.min(6, (tonumber(var('Decimals')) or 0) + d))
	write('Decimals', tostring(v))
	Paint()
end

-- The typed name is handed over in a measure, so special characters cannot break the command
function SetName(measureName)
	local v = (SKIN:GetMeasure(measureName):GetStringValue() or ''):gsub('"', "'")
	write('Name', trim(v))
	Paint()
end

-- Empties the name of the entry, so the name from HWiNFO is shown again
function ClearName()
	write('Name', '')
	Paint()
end
