--
-- Limits typed by the user, shared by Alarm.lua and HWiNFOPicker.lua (loaded with dofile, returns a table).
-- "85" or ">85" = from 85 upwards, "<500" = from 500 downwards, "<500 >2000" = both.
-- Numbers may be typed with the separators set in Windows, they are stored with a point.
--
local L = {}

local function separator(name, default)
	local m = SKIN:GetMeasure(name)
	local s = m and m:GetStringValue()
	-- '0' = the registry has not been read yet
	if s == nil or s == '' or s == '0' then return default end
	return s
end

-- "1.234,5" / "1,234.5" / "65.000" / "0,125" -> "1234.5" / "1234.5" / "65000" (separators permitting) / "0.125"
local function number(text)
	local minus = text:match('^%s*%-') and '-' or ''
	local s = text:gsub('[^%d.,]', '')
	if not s:match('%d') then return nil end
	local last = s:match('.*()[.,]')
	if last then
		local char = s:sub(last, last)
		local _, same = s:gsub('%' .. char, '')
		local _, all = s:gsub('[.,]', '')
		local thousands = (same > 1 and same == all)
			or (all == 1 and char == separator('MeasureNumberThousand', ',') and s:match('^[1-9]%d?%d?[.,]%d%d%d$'))
		local whole, rest = s:sub(1, last - 1):gsub('[.,]', ''), s:sub(last + 1)
		s = thousands and (whole .. rest) or ((whole == '' and '0' or whole) .. (rest ~= '' and '.' .. rest or ''))
	end
	return tonumber(s) and (minus .. s) or nil
end

-- User input -> form that is stored, '' when there is no number in it
function L.clean(text)
	local out = {}
	for sign, value in tostring(text or ''):gmatch('([<>]?)=?([^<>]+)') do
		local n = number(value)
		if n then out[#out + 1] = (sign == '' and '>' or sign) .. n end
	end
	return table.concat(out, ' ')
end

-- Stored limits -> { { below = bool, value = number }, ... }
function L.parse(text)
	local list = {}
	for sign, value in L.stored(text):gmatch('([<>])(%-?[%d.]+)') do
		list[#list + 1] = { below = (sign == '<'), value = tonumber(value) }
	end
	return list
end

-- Values written by Set are kept, everything else (typed into the file by hand) is cleaned first
function L.stored(text)
	text = tostring(text or '')
	local rest = text:gsub('[<>]%-?%d+%.?%d*', ''):gsub('%s', '')
	return (rest == '') and text or L.clean(text)
end

-- Stored limits -> text for the input field
function L.show(text)
	return (L.stored(text):gsub('%.', (separator('MeasureNumberDecimal', '.'):gsub('%%', '%%%%'))))
end

-- 'above' / 'below' when the value has reached one of the limits
function L.reached(list, value)
	for _, limit in ipairs(list) do
		if limit.below and value <= limit.value then return 'below' end
		if not limit.below and value >= limit.value then return 'above' end
	end
	return nil
end

return L
