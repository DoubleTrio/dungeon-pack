require 'trios_dungeon_pack.helpers'

local descriptions = {}

function descriptions.Number(value, color)
  return M_HELPERS.MakeColoredText(tostring(value), color or PMDColor.Cyan)
end

function descriptions.CheckpointProgression(values, color, options)
  local current
  if not (options and options.collection) then
    current = SV.Terrasphere.CheckpointProgression + 1
  end
  local parts = {}
  for index, value in ipairs(values) do
    parts[index] = index == current
      and descriptions.Number(value, color)
      or tostring(value)
  end
  local lines = {}
  for first = 1, #parts, 3 do
    lines[#lines + 1] = table.concat(parts, "/", first, math.min(first + 2, #parts))
  end
  return table.concat(lines, "/\n")
end

function descriptions.Format(definition, options)
  local values = {}
  return (definition.description:gsub("{([^{}]+)}", function(token)
    local name, singular, plural = token:match("^([%w_]+):plural:([^:]+):([^:]+)$")
    name = name or token
    local variable = (definition.description_vars or {})[name]
    local label = "Description " .. tostring(definition.id or "<unnamed>") .. ": " .. name
    assert(variable and (type(variable.field) == "string" or type(variable.get) == "function" or variable.value ~= nil),
      label .. " has no field binding")
    local format = variable.format or "number"
    assert(format == "number" or format == "percent" or format == "money" or format == "text",
      label .. " has an unsupported format")
    local value = values[name]
    if value == nil then
      if variable.field then
        value = definition[variable.field]
      elseif variable.get then
        value = variable.get(definition, options)
      else
        value = variable.value
      end
      values[name] = value
    end
    if format == "text" then
      assert(type(value) == "string", label .. " must resolve to text")
    else
      assert(type(value) == "number", label .. " must reference a numeric field")
    end

    if singular then
      assert(type(value) == "number", label .. " needs a numeric plural count")
      return value == 1 and singular or plural
    end
    local color = variable.color
    if format == "text" then
      return color and M_HELPERS.MakeColoredText(value, color) or value
    elseif format == "number" then
      return descriptions.Number(value, color)
    end
    local suffix = format == "percent" and "%" or ((variable.space == false and "" or " ") .. PMDSpecialCharacters.Money)
    return M_HELPERS.MakeColoredText(tostring(value) .. suffix, color or PMDColor.Cyan)
  end))
end

return descriptions
