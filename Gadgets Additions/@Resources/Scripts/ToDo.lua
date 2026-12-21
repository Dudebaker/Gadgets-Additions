-- ToDo skin helper: removes entries and keeps the list compact
function Initialize()
    path = SELF:GetOption('VarPath')
    max = tonumber(SELF:GetOption('Max')) or 20
    -- entries whose text was cleared in the editor are removed
    local t, n = Load()
    local keep = {}
    for _, e in ipairs(t) do
        if e.text:match('%S') then keep[#keep + 1] = e end
    end
    if #keep ~= n then Save(keep, n) return end
    Paint()
end

function Update()
    Paint()
end

-- a trailing "@24.12." or "@24.12.2027" is shown as due date on the right
function Paint()
    local t = Load()
    local now = os.date('*t')
    local today = os.time({ year = now.year, month = now.month, day = now.day, hour = 12 })
    for i, e in ipairs(t) do
        local text, d, m, y = e.text:match('^(.-)%s*@(%d%d?)%.(%d%d?)%.?(%d*)%s*$')
        local meter = 'MeterTodo' .. i
        if text then
            d, m = tonumber(d), tonumber(m)
            y = tonumber(y) or now.year
            if y < 100 then y = y + 2000 end
            local due = os.time({ year = y, month = m, day = d, hour = 12 })
            local color = '255,255,255,150'
            if e.done ~= '1' then
                if due < today then color = '232,17,35,255'
                elseif due == today then color = '255,170,0,255' end
            end
            local label = string.format('%02d.%02d.', d, m)
            if y ~= now.year then label = label .. string.sub(tostring(y), 3) end
            SKIN:Bang('!SetOption', meter, 'Text', text)
            SKIN:Bang('!SetOption', meter .. 'Due', 'Text', label)
            SKIN:Bang('!SetOption', meter .. 'Due', 'FontColor', color)
            SKIN:Bang('!SetVariable', 'Todo' .. i .. 'DueW', (y ~= now.year) and '50' or '38')
        else
            SKIN:Bang('!SetVariable', 'Todo' .. i .. 'DueW', '0')
        end
    end
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

function Load()
    local n = tonumber(SKIN:GetVariable('CountTodo')) or 0
    if n > max then n = max end
    local t = {}
    for i = 1, n do
        t[i] = { text = SKIN:GetVariable('Todo' .. i) or '', done = SKIN:GetVariable('Todo' .. i .. 'Done') or '0' }
    end
    return t, n
end

function Save(t, n)
    for i = 1, math.max(#t, n) do
        local e = t[i] or { text = '', done = '0' }
        SKIN:Bang('!WriteKeyValue', 'Variables', 'Todo' .. i, e.text, path)
        SKIN:Bang('!WriteKeyValue', 'Variables', 'Todo' .. i .. 'Done', e.done, path)
    end
    SKIN:Bang('!WriteKeyValue', 'Variables', 'CountTodo', tostring(#t), path)
    SKIN:Bang('!RefreshGroup', 'ToDo')
end

function Remove(i)
    local t, n = Load()
    if i >= 1 and i <= #t then table.remove(t, i) end
    Save(t, n)
end

function Move(i, dir)
    local t, n = Load()
    local j = i + dir
    if i >= 1 and i <= #t and j >= 1 and j <= #t then t[i], t[j] = t[j], t[i] end
    Save(t, n)
end

function ClearDone()
    local t, n = Load()
    local keep = {}
    for _, e in ipairs(t) do
        if e.done ~= '1' then keep[#keep + 1] = e end
    end
    Save(keep, n)
end
