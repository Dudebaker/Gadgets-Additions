--
-- Returns the cover file of the measure given in "Source" when that file exists,
-- otherwise the image given in "Fallback" (WebNowPlaying reports a cover path
-- before the browser has delivered a cover).
--
function Initialize()
	source = SKIN:GetMeasure(SELF:GetOption('Source'))
	fallback = SELF:GetOption('Fallback')
end

function Update()
	local path = source and source:GetStringValue() or ''
	if path ~= '' and path ~= fallback then
		local f = io.open(path, 'rb')
		if f then
			f:close()
			return path
		end
	end
	return fallback
end
