local EnchantmentRarity = require 'trios_dungeon_pack.terrasphere.enchantments.rarities'
local group = {}

function group.Obfuscation(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "OBFUSCATION_ENEMY",
    name = "Obfuscation",
    radius = 1,
    description = "Your party's vision is reduced by {radius} tiles",
    description_vars = {
      radius = { field = "radius", format = "number", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnRefresh:Add(5, RogueEssence.Dungeon.RefreshScriptEvent("TerrasphereAdjustVision",
        Serpent.line({ Amount = -self.radius })))
    end,
  })
end


function group.MysteriousWind(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "MYSTERIOUS_WIND",
    name = "Mysterious Wind",
    description = "Your party's vision is limited to {radius} tiles",
    description_vars = {
      radius = { field = "radius", format = "number", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnRefresh:Add(5, RogueEssence.Dungeon.RefreshScriptEvent("TerrasphereAdjustVision",
        Serpent.line({ Amount = -self.radius })))
    end,
  })
end

function group.HalfTime(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "HALF_TIME_ENEMY",
    name = "Half Time",
    description = "Print the remaining wind turns at the start of each floor",
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(5,
        RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereHalfTime", "{}"))
    end,
  })
end

return group
