local EnchantmentRarity = require 'trios_dungeon_pack.terrasphere.enchantments.rarities'
local helpers = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.helpers'
local group = {}


function group.WasteAway(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "WASTE_AWAY_ENEMY",
    name = "Waste Away",
    amount = 1,
    description = "At the start of each floor, each member in the active party loses {amount} PP",
    description_vars = {
      amount = { field = "amount", format = "number", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(2, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereWasteAway",
        Serpent.line({ Amount = self.amount })))
    end,
  })
end

return group
