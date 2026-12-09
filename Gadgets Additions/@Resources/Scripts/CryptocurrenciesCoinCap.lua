-- Builds ONE CoinCap request for all coins (/v3/assets?ids=a,b,c) instead of one request per coin.
-- Every request costs API credits, so this saves (CountSection1 - 1) credits per refresh.
-- @version 1.0.0

function Initialize()
	parentMeasure = SELF:GetOption('ParentMeasure', 'MeasureCoinCap')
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

	local base = SKIN:GetVariable('URLAPI', ''):gsub('/+$', '')
	SKIN:Bang('!SetOption', parentMeasure, 'URL', base .. '?ids=' .. table.concat(list, ','))
	SKIN:Bang('!EnableMeasure', parentMeasure)
	return #list
end
