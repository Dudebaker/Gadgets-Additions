-- Builds ONE CoinCap request for all coins (/v3/assets?ids=a,b,c) instead of one request per coin.
-- Every request costs API credits, so this saves (CountSection1 - 1) credits per refresh.
-- Parse() distributes the answer to the String measures of each coin (option CoinCapField = JSON key)
-- and shows API errors (e.g. monthly credit limit reached) in the skin.
-- @version 2.0.0

local fields = { 'Name', 'Symbol', 'Price', 'Change', 'Volume', 'Rank', 'MarketCap', 'Supply', 'MaxSupply', 'Vwap' }

function Initialize()
	parentMeasure = SELF:GetOption('ParentMeasure', 'MeasureCoinCap')
	loadingMeter = SELF:GetOption('LoadingMeter', 'MeterLoading')
end

function Update()
	local count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
	local seen, list = {}, {}
	for i = 1, count do
		local id = tostring(SKIN:GetVariable('Market' .. i, '') or ''):lower():gsub('[^%w%-]', '')
		if id ~= '' and not seen[id] then
			seen[id] = true
			table.insert(list, id)
		end
	end

	if SKIN:GetVariable('Disabled', '0') ~= '0' or #list == 0 then return 0 end

	if tostring(SKIN:GetVariable('APIKey', '') or ''):match('^%s*$') then
		SKIN:Bang('!SetOption', loadingMeter, 'Text', '#LANG_CRYPTOCURRENCIES_APIKEY_MISSING#')
		SKIN:Bang('!SetVariable', 'Disabled', '1')
		SKIN:Bang('!UpdateMeter', '*')
		SKIN:Bang('!Redraw')
		return 0
	end

	local base = SKIN:GetVariable('URLAPI', ''):gsub('/+$', '')
	SKIN:Bang('!SetOption', parentMeasure, 'URL', base .. '?ids=' .. table.concat(list, ','))
	SKIN:Bang('!EnableMeasure', parentMeasure)
	return #list
end

-- value of "key" inside one JSON object (string, number or null)
local function Field(obj, key)
	local v = obj:match('"' .. key .. '"%s*:%s*"(.-)"%s*[,}]')
	if v == nil then v = obj:match('"' .. key .. '"%s*:%s*([^,}%s]+)') end
	return v or ''
end

-- splits the "data" array into its top level objects (braces inside strings are ignored)
local function Objects(text)
	local list = {}
	local s = text:find('"data"%s*:%s*%[')
	if not s then return list end
	local depth, start, inString, escape = 0, nil, false, false
	for i = text:find('%[', s) + 1, #text do
		local c = text:sub(i, i)
		if inString then
			if escape then escape = false
			elseif c == '\\' then escape = true
			elseif c == '"' then inString = false end
		elseif c == '"' then inString = true
		elseif c == '{' then
			depth = depth + 1
			if depth == 1 then start = i end
		elseif c == '}' then
			depth = depth - 1
			if depth == 0 and start then table.insert(list, text:sub(start, i)); start = nil end
		elseif c == ']' and depth == 0 then break end
	end
	return list
end

function ShowError(message)
	SKIN:Bang('!SetOption', loadingMeter, 'Text', 'CoinCap: ' .. message)
	SKIN:Bang('!SetVariable', 'Disabled', '1')
	SKIN:Bang('!UpdateMeter', '*')
	SKIN:Bang('!Redraw')
end

function Parse()
	local text = SKIN:GetMeasure(parentMeasure):GetStringValue() or ''
	local objects = Objects(text)
	if #objects == 0 then
		local message = text:match('"message"%s*:%s*"(.-)"') or text:match('"error"%s*:%s*"(.-)"')
		if message then ShowError(message) end
		return
	end

	local byId = {}
	for _, obj in ipairs(objects) do
		local id = Field(obj, 'id')
		if id ~= '' then byId[id] = obj end
	end

	local count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
	for i = 1, count do
		local id = tostring(SKIN:GetVariable('Market' .. i, '') or ''):lower():gsub('[^%w%-]', '')
		local obj = byId[id]
		for _, suffix in ipairs(fields) do
			local name = 'MeasureMarket' .. i .. suffix
			local measure = SKIN:GetMeasure(name)
			if measure then
				local key = measure:GetOption('CoinCapField')
				local value = obj and Field(obj, key) or (suffix == 'Name' and 'n/a' or '')
				SKIN:Bang('!SetOption', name, 'String', value)
			end
		end
	end
end
