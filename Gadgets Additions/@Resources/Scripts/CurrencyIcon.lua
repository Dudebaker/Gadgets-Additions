-- Icon URL for a currency code: the bundled fiat icon (@Resources\Images\Currencies\<code>.png) if there is one,
-- otherwise the CoinCap icon (#URLCurrencyIcon# or #URLIcon#, <code>, #URLIconPostfix#).
-- Inline: [MeasureCurrencyIcon:Url('EUR')]
-- Or with the options Code=EUR and Target=MeasureX on the script measure: sets the URL of the WebParser
-- measure MeasureX (Download=1, Disabled=1) once, enables and updates it.

local dir, cdn, postfix, done

function Initialize()
	dir = SKIN:GetVariable('@') .. 'Images\\Currencies\\'
	cdn = SKIN:GetVariable('URLCurrencyIcon', SKIN:GetVariable('URLIcon', 'https://assets.coincap.io/assets/icons/'))
	postfix = SKIN:GetVariable('URLCurrencyIconPostfix', SKIN:GetVariable('URLIconPostfix', '@2x.png'))
	done = false
end

function Url(code)
	code = string.lower(tostring(code or '')):gsub('[^%w]', '')
	if code == '' then code = 'generic' end
	local path = dir .. code .. '.png'
	local f = io.open(path, 'rb')
	if f then
		f:close()
		return 'file:///' .. (path:gsub('\\', '/'):gsub(' ', '%%20'))
	end
	return cdn .. code .. postfix
end

function Update()
	if not done then
		done = true
		local code, target = SELF:GetOption('Code', ''), SELF:GetOption('Target', '')
		if code ~= '' and target ~= '' then
			SKIN:Bang('!SetOption', target, 'URL', Url(code))
			SKIN:Bang('!EnableMeasure', target)
			SKIN:Bang('!CommandMeasure', target, 'Update')
		end
	end
	return 0
end
