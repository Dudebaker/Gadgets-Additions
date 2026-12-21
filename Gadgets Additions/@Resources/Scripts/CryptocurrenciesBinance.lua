-- CryptocurrenciesBinance.lua
-- Splits every coin entry (Market1..CountSection1) into base and target currency ("BTC" uses the default target
-- currency from the settings, "BTC/USDT" its own), sets Market#Base / Market#Quote / Market#Label / Market#IconURL,
-- Market#QuoteIconURL, the URL of MeasureMarket#Data (public Binance market data, no API key) and enables the measures.

local QUOTE_ALIAS = { USD = 'USDT' }
local WINDOW = { ['1h'] = '1h', ['24h'] = '1d', ['7d'] = '7d' }

-- bundled fiat icon if there is one, otherwise the CoinCap icon
local function IconURL(code, cdn, postfix)
	local path = SKIN:GetVariable('@') .. 'Images\\Currencies\\' .. code:lower() .. '.png'
	local f = io.open(path, 'rb')
	if f then
		f:close()
		return 'file:///' .. (path:gsub('\\', '/'):gsub(' ', '%%20'))
	end
	return cdn .. code:lower() .. postfix
end

local function Clean(value)
	value = tostring(value or ''):upper()
	return (value:gsub('[^%w]', ''))
end

function Initialize()
end

function Update()
	local count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
	local default = Clean(SKIN:GetVariable('Currency', 'EUR'))
	if default == '' then default = 'EUR' end
	default = QUOTE_ALIAS[default] or default

	local window = WINDOW[string.lower(SKIN:GetVariable('MarketChangeTimeSpan', '24h'))] or '1d'
	local api = SKIN:GetVariable('URLAPI', '')
	local icon, iconPostfix = SKIN:GetVariable('URLIcon', ''), SKIN:GetVariable('URLIconPostfix', '')

	for i = 1, count do
		local raw = tostring(SKIN:GetVariable('Market' .. i, '') or ''):upper()
		local base, quote = raw:match('^%s*([%w]+)%s*[/%-_:]%s*([%w]+)%s*$')
		if not base then
			base, quote = Clean(raw), default
		end
		quote = QUOTE_ALIAS[quote] or quote

		local m = 'Market' .. i
		SKIN:Bang('!SetVariable', m .. 'Base', base)
		SKIN:Bang('!SetVariable', m .. 'Quote', quote)
		if base == '' then
			SKIN:Bang('!SetOption', 'Measure' .. m .. 'TargetIconOK', 'Formula', '0')
			SKIN:Bang('!UpdateMeasure', 'Measure' .. m .. 'TargetIconOK')
			SKIN:Bang('!SetVariable', m .. 'Label', SKIN:GetVariable('LANG_CRYPTOCURRENCIES_BINANCE_EMPTY', '-'))
		else
			SKIN:Bang('!SetVariable', m .. 'Label', base .. ' / ' .. quote)
			SKIN:Bang('!SetVariable', m .. 'IconURL', icon .. base:lower() .. iconPostfix)
			SKIN:Bang('!SetVariable', m .. 'QuoteIconURL', IconURL(quote, icon, iconPostfix))
			SKIN:Bang('!SetOption', 'Measure' .. m .. 'TargetIconOK', 'Formula', '1')
			SKIN:Bang('!UpdateMeasure', 'Measure' .. m .. 'TargetIconOK')
			SKIN:Bang('!SetOption', 'MeasureMarket' .. i .. 'Data', 'URL', api .. '?symbol=' .. base .. quote .. '&windowSize=' .. window)
			SKIN:Bang('!EnableMeasure', 'MeasureMarket' .. i .. 'Data')
			SKIN:Bang('!EnableMeasure', 'MeasureMarket' .. i .. 'Icon')
			SKIN:Bang('!EnableMeasure', 'MeasureMarket' .. i .. 'TargetIcon')
		end
	end
	SKIN:Bang('!UpdateMeter', '*')
	SKIN:Bang('!Redraw')
	return count
end
