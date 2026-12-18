require 'trios_dungeon_pack.helpers'

local keywords = {}

keywords.definitions = {
  BAG_SIZE = {
    id = "BAG_SIZE",
    title = "Bag size",
    explanation = "Maximum number of items the bag can hold",
    color = PMDColor.Cyan,
  },
  ACTIVE_PARTY = {
    id = "ACTIVE_PARTY",
    title = "Active party",
    explanation = "The members not inside the assembly",
    color = PMDColor.Yellow,
  },
}

function keywords.GetDescription(definition, options)
  local lines = { definition:get_description(options) }
  local seen = {}
  for _, id in ipairs(definition.keywords or {}) do
    local keyword = assert(keywords.definitions[id], "Unknown enchantment keyword: " .. tostring(id))
    if not seen[id] then
      lines[#lines + 1] = M_HELPERS.MakeColoredText(keyword.title, keyword.color) ..
          ": " .. keyword.explanation
      seen[id] = true
    end
  end
  return table.concat(lines, "\n")
end

return keywords
