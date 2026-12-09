-- RepeatSection v1.3
-- LICENSE: Creative Commons Attribution-Non-Commercial-Share Alike 3.0
-- Author: alatsombath from 'Ocean', 'Generate Bands' skin
-- Author2: Dudebaker (modified the original version)
-- v1.3: Templates are read through utf16BomHandler (UTF-16 LE BOM, UTF-8 and UTF-8 BOM templates work),
--       '%' in replacement strings is escaped, errors are logged instead of silently writing nothing.

-- Escapes '%' so a string can safely be used as gsub replacement
local function escapeReplacement(s)
  return (string.gsub(s, "%%", "%%%%"))
end

function Initialize()
  local utf16BomHandler = dofile(SKIN:MakePathAbsolute("Scripts\\utf16BomHandler.lua"))
  local readPath = SKIN:ReplaceVariables(SELF:GetOption("ReadFile"))
  local readFile, readErr = utf16BomHandler.read(readPath)
  if not readFile then
    SKIN:Bang('!Log', 'RepeatSection: cannot read ' .. readPath .. ' (' .. tostring(readErr) .. ')', 'Error')
    return
  end
  local index, section, gsub = 1, {}, string.gsub
  local substitution, lowerLimit, upperLimit = SELF:GetOption("Substitution"), SELF:GetNumberOption("LowerLimit") + 1, SELF:GetNumberOption("UpperLimit") + 1
  local evenString, oddString = SELF:GetOption("EvenString", ""), SELF:GetOption("OddString", "")
  local searchString, searchStringAppend, searchStringPrepend = SELF:GetOption("SearchString", ""), SELF:GetOption("SearchStringAppend", ""), SELF:GetOption("SearchStringPrepend", "")

  local tmpAppend, tmpPrepend

  for i = lowerLimit, upperLimit do
    section[index] = gsub(readFile, substitution, i-1)

    if isempty(evenString) and not isempty(oddString) then
      if i % 2 == 0 then
        section[index] = gsub(section[index], evenString, escapeReplacement(oddString))
      else
        section[index] = gsub(section[index], oddString, escapeReplacement(evenString))
      end
    end

    if i > 2 then
      if not isempty(searchString) and (not isempty(searchStringAppend) or not isempty(searchStringPrepend)) then
        tmpAppend = searchString
        tmpPrepend = ""

        for j = 1, i-2 do
          tmpAppend = tmpAppend .. searchStringAppend
        end

        for j = 1, i-2 do
          tmpPrepend = tmpPrepend .. searchStringPrepend
        end

        tmpPrepend = tmpPrepend .. searchString

        if not isempty(searchStringAppend) then
          section[index] = gsub(section[index], searchString, escapeReplacement(tmpAppend))
        end

        if not isempty(searchStringPrepend) then
          section[index] = gsub(section[index], searchString, escapeReplacement(tmpPrepend))
        end
      end
    end

    index = index + 1
  end

  local writePath = SKIN:ReplaceVariables(SELF:GetOption("WriteFile"))
  local ok, writeErr = utf16BomHandler.write(writePath, table.concat(section, "\n\n"))
  if not ok then
    SKIN:Bang('!Log', 'RepeatSection: cannot write ' .. writePath .. ' (' .. tostring(writeErr) .. ')', 'Error')
  end

  --local file = io.open(SKIN:ReplaceVariables(SELF:GetOption("WriteFile")), "w")
  --local BOM = '\239\187\191'
  --file:write(BOM)
  --file:write(table.concat(section, "\n\n"))
  --file:close()

  --SKIN:Bang('!Log', 'Created ' .. SELF:GetOption("WriteFile"))
end

function isempty(s)
  return s == nil or s == ''
end