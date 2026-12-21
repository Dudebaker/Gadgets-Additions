--
-- Update Checker: asks the GitHub API for the latest release every few hours. When it is newer than the
-- installed version (and not skipped), the window is moved to the lower right corner and shown with the
-- release notes. The window stays hidden otherwise.
--
local CHECK_EVERY = 6 * 3600    -- seconds between two checks
local RETRY_AFTER = 900         -- seconds until the next try after a failed request
local REMIND_AFTER = 24 * 3600  -- "Remind me later"
local LINES = 5                 -- lines that stay visible when scrolled to the end

local nextCheck, lines, offset, latest, url = 0, {}, 0, '', ''

local function number(version)
	local a, b, c = string.match(version or '', '(%d+)%.(%d+)%.(%d+)')
	if not a then return nil end
	return tonumber(a) * 1000000 + tonumber(b) * 1000 + tonumber(c)
end

-- JSON string starting right after its opening quote -> plain text
local function unescape(page, from)
	local out, i = {}, from
	while i <= #page do
		local c = page:sub(i, i)
		if c == '"' then break end
		if c == '\\' then
			local n = page:sub(i + 1, i + 1)
			if n == 'n' then out[#out + 1] = '\n'
			elseif n == 'r' or n == 't' then out[#out + 1] = (n == 't') and '    ' or ''
			elseif n == 'u' then
				local code = tonumber(page:sub(i + 2, i + 5), 16) or 63
				out[#out + 1] = (code < 128) and string.char(code) or '[\\x' .. page:sub(i + 2, i + 5) .. ']'
				i = i + 4
			else out[#out + 1] = n end
			i = i + 2
		else
			out[#out + 1] = c
			i = i + 1
		end
	end
	return table.concat(out)
end

-- Markdown of the release notes -> lines for the String meter
local function format(body)
	local result = {}
	for line in (body .. '\n'):gmatch('(.-)\n') do
		line = line:gsub('%s+$', '')
		line = line:gsub('%[([^%]]+)%]%(https?://[^%)]+%)', '%1')  -- [text](link) -> text
		line = line:gsub('#', '')
		local heading = line:match('^%*%*(.-):?%*%*:?$')
		if heading then
			if #result > 0 then result[#result + 1] = '' end
			result[#result + 1] = heading
		elseif line:match('^%s*[%-%*]%s+') then
			result[#result + 1] = '[\\x2022] ' .. line:gsub('^%s*[%-%*]%s+', ''):gsub('%*%*', '')
		elseif line ~= '' then
			result[#result + 1] = (line:gsub('%*%*', ''))
		end
	end
	return result
end

local function paint()
	local part = {}
	for i = offset + 1, #lines do part[#part + 1] = lines[i] end
	SKIN:Bang('!SetOption', 'MeterChanges', 'Text', table.concat(part, '\n'))
	SKIN:Bang('!SetOption', 'MeterScrollUp', 'Hidden', (offset > 0) and '0' or '1')
	SKIN:Bang('!SetOption', 'MeterScrollDown', 'Hidden', (offset < math.max(0, #lines - LINES)) and '0' or '1')
	SKIN:Bang('!UpdateMeterGroup', 'Changes')
	SKIN:Bang('!Redraw')
end

function Initialize()
	nextCheck = 0
end

function Update()
	if os.time() >= nextCheck then
		nextCheck = os.time() + RETRY_AFTER
		SKIN:Bang('!CommandMeasure', 'MeasureReleases', 'Update')
	end
	return 0
end

-- FinishAction of the WebParser measure
function Check()
	local page = SKIN:GetMeasure('MeasureReleases'):GetStringValue()
	local installed = number(SKIN:GetVariable('Version', '0.0.0')) or 0
	local best
	for tag in page:gmatch('"tag_name"%s*:%s*"([^"]*)"') do
		local n = number(tag)
		if n and (not best or n > best) then best, latest = n, tag:gsub('^[vV]', '') end
	end
	if not best then return end
	nextCheck = os.time() + CHECK_EVERY
	if best <= installed or latest == SKIN:GetVariable('UpdateSkipVersion', '') then
		SKIN:Bang('!Hide')
		return
	end
	url = page:match('"html_url"%s*:%s*"(https://github%.com/[^"]-/releases/tag/[^"]*)"') or SKIN:GetVariable('URLReleases', '')
	local _, at = page:find('"body"%s*:%s*"')
	lines = at and format(unescape(page, at + 1)) or {}
	offset = 0
	SKIN:Bang('!SetVariable', 'LatestVersion', latest)
	SKIN:Bang('!SetVariable', 'LatestURL', url)
	SKIN:Bang('!UpdateMeterGroup', 'Head')
	paint()
	SKIN:Bang('!Move', '(#WORKAREAX# + #WORKAREAWIDTH# - (#Width# * #Scale#) - 16)', '(#WORKAREAY# + #WORKAREAHEIGHT# - (#Height# * #Scale#) - 16)')
	SKIN:Bang('!ZPos', '1')
	SKIN:Bang('!ShowFade')
end

function Scroll(by)
	local to = math.max(0, math.min(offset + by, math.max(0, #lines - LINES)))
	if to ~= offset then
		offset = to
		paint()
	end
end

function Later()
	nextCheck = os.time() + REMIND_AFTER
	SKIN:Bang('!HideFade')
end

function Skip()
	SKIN:Bang('!WriteKeyValue', 'Variables', 'UpdateSkipVersion', latest, SKIN:GetVariable('VarPath'))
	SKIN:Bang('!SetVariable', 'UpdateSkipVersion', latest)
	SKIN:Bang('!HideFade')
end

function Open()
	if url ~= '' then SKIN:Bang('["' .. url .. '"]') end
end
