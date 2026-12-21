--
-- History line for the market skins (stocks, currencies, cryptocurrencies).
-- Every few minutes the current price of each entry is remembered (24 hours at most, kept in
-- DownloadFile\History.txt) and drawn as a faint line behind the price rows:
-- green when the price is above the oldest value, red when it is below.
--
local INTERVAL = 300        -- seconds between two remembered prices
local MAXAGE = 24 * 3600    -- seconds a price is kept
local POLL = 30             -- seconds between two looks at the measures
local history = {}          -- key -> { {t, v}, ... }
local file, band, lastPoll, lastSave, dirty = nil, 24, 0, 0, false

local function load()
	local f = io.open(file, 'r')
	if not f then return end
	for line in f:lines() do
		local key, data = line:match('^(.-)|(.*)$')
		if key then
			local pts = {}
			for t, v in data:gmatch('(%d+):([%d%.eE%+%-]+)') do
				pts[#pts + 1] = { tonumber(t), tonumber(v) }
			end
			history[key] = pts
		end
	end
	f:close()
end

local function save(keep)
	local f = io.open(file, 'w')
	if not f then return end
	for key, pts in pairs(history) do
		if keep[key] and #pts > 0 then
			local out = {}
			for i, p in ipairs(pts) do out[i] = p[1] .. ':' .. p[2] end
			f:write(key, '|', table.concat(out, ','), '\n')
		end
	end
	f:close()
	lastSave, dirty = os.time(), false
end

local function number(s)
	if not s then return nil end
	return tonumber((s:gsub('[,%s]', '')))
end

local function draw(i, pts, width)
	local meter = 'MeterMarket' .. i .. 'Spark'
	if not SKIN:GetMeter(meter) then return end
	-- a line needs a few points, two of them only look like a strike-through
	if #pts < 4 then
		SKIN:Bang('!SetOption', meter, 'Spark', '0,0 | LineTo 1,0')
		SKIN:Bang('!SetOption', meter, 'Shape', 'Path Spark | StrokeWidth 0 | Fill Color 0,0,0,0')
		return
	end
	local t0, t1 = pts[1][1], pts[#pts][1]
	local lo, hi = pts[1][2], pts[1][2]
	for _, p in ipairs(pts) do
		if p[2] < lo then lo = p[2] end
		if p[2] > hi then hi = p[2] end
	end
	local span, range = math.max(1, t1 - t0), hi - lo
	local top = 24
	local path = {}
	for n, p in ipairs(pts) do
		local x = (p[1] - t0) / span * width
		local y = top + ((range > 0) and (1 - (p[2] - lo) / range) or 0.5) * band
		path[n] = string.format((n == 1) and '%.1f,%.1f' or 'LineTo %.1f,%.1f', x, y)
	end
	local first, last = pts[1][2], pts[#pts][2]
	local color = (last > first) and '0,255,0,55' or ((last < first) and '255,60,60,60' or '200,200,200,60')
	SKIN:Bang('!SetOption', meter, 'Spark', table.concat(path, ' | '))
	SKIN:Bang('!SetOption', meter, 'Shape', 'Path Spark | StrokeWidth 1.5 | Stroke Color ' .. color .. ' | Fill Color 0,0,0,0 | StrokeLineJoin Round')
end

function Initialize()
	file = SKIN:GetVariable('CURRENTPATH') .. 'DownloadFile\\History.txt'
	band = tonumber(SELF:GetOption('Band', '24')) or 24
	load()
	lastPoll = 0
end

function Update()
	if SKIN:GetVariable('Sparkline', '1') ~= '1' then return 0 end
	local now = os.time()
	if now - lastPoll < POLL then return 0 end
	lastPoll = now
	local count = tonumber(SKIN:GetVariable('CountSection1', '0')) or 0
	local width = (tonumber(SKIN:ReplaceVariables('#Width#')) or 160) - 20
	local keep = {}
	for i = 1, count do
		local key = SKIN:GetVariable('Market' .. i, '')
		local m = SKIN:GetMeasure('MeasureMarket' .. i .. 'Price')
		if key ~= '' and m then
			keep[key] = true
			local pts = history[key] or {}
			history[key] = pts
			local v = number(m:GetStringValue())
			if v and v > 0 then
				local last = pts[#pts]
				if not last or now - last[1] >= INTERVAL then
					pts[#pts + 1] = { now, v }
					dirty = true
				elseif last[2] ~= v and #pts > 1 then
					-- between two remembered prices the newest point follows the live price
					last[2] = v
				end
				while #pts > 0 and now - pts[1][1] > MAXAGE do table.remove(pts, 1) end
			end
			draw(i, pts, width)
		end
	end
	if dirty and now - lastSave >= 60 then save(keep) end
	SKIN:Bang('!UpdateMeterGroup', 'Spark')
	SKIN:Bang('!Redraw')
	return 0
end
