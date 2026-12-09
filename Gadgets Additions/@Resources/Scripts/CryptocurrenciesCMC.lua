-- CryptocurrenciesCMC.lua
-- Builds ONE CoinMarketCap request for all configured coins (Market1..CountSection1):
--   symbols are trimmed, upper-cased, reduced to [A-Z0-9], empty slots and duplicates are skipped (never ",,").
-- Sets the URL of the parent WebParser (option ParentMeasure) and enables it.
-- Without an API key the parent stays disabled and the loading meter (option LoadingMeter) shows a hint instead.

local function Clean(value, pattern)
	value = tostring(value or '')
	value = value:gsub(pattern, '')
	return value:upper()
end

function Initialize()
	parentMeasure = SELF:GetOption('ParentMeasure', 'MeasureCMC')
	loadingMeter = SELF:GetOption('LoadingMeter', 'MeterLoading')
end

function Update()
	local count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
	local seen, list = {}, {}
	for i = 1, count do
		local symbol = Clean(SKIN:GetVariable('Market' .. i, ''), '[^%w]')
		SKIN:Bang('!SetVariable', 'Market' .. i .. 'Key', symbol)
		if symbol ~= '' and not seen[symbol] then
			seen[symbol] = true
			table.insert(list, symbol)
		end
	end
	local symbols = table.concat(list, ',')

	local currency = Clean(SKIN:GetVariable('Currency', 'USD'), '[^%w]')
	if currency == '' then currency = 'USD' end

	local apiKey = tostring(SKIN:GetVariable('APIKey', '') or ''):gsub('^%s+', ''):gsub('%s+$', '')

	SKIN:Bang('!SetVariable', 'CMCSymbols', symbols)
	SKIN:Bang('!SetVariable', 'CMCCurrency', currency)

	-- skin is being (re)generated
	if SKIN:GetVariable('Disabled', '0') ~= '0' then return 0 end

	if apiKey == '' then
		-- variable reference (not its value): the meter has DynamicVariables=1 and resolves it like Text=#LANG_...#
		SKIN:Bang('!SetOption', loadingMeter, 'Text', '#LANG_CRYPTOCURRENCIES_CMC_APIKEY_MISSING#')
		SKIN:Bang('!SetVariable', 'Disabled', '1')
		SKIN:Bang('!UpdateMeter', '*')
		SKIN:Bang('!Redraw')
		return 0
	end

	if symbols == '' then return 0 end

	local url = SKIN:GetVariable('URLAPI', '') .. '?symbol=' .. symbols .. '&convert=' .. currency .. '&skip_invalid=true'
	SKIN:Bang('!SetOption', parentMeasure, 'URL', url)
	-- Enabling starts exactly one download now and then one every UpdateRate (no extra !CommandMeasure Update,
	-- which would cost a second API credit).
	SKIN:Bang('!EnableMeasure', parentMeasure)
	return 1
end
