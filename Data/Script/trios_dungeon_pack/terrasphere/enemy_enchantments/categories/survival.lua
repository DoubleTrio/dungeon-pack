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

function group.Leftovers(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "LEFTOVERS_ENEMY",
    name = "Leftovers",
    recovery = 10,
    turns = 3,
    description = "Enemies recover {recovery} of their max HP every {turns} {turns:plural:turn:turns}.",
    description_vars = {
      recovery = { field = "recovery", format = "percent", color = PMDColor.Red },
      turns = { field = "turns", format = "number", color = PMDColor.Cyan },
    },
    set_active_effects = function(self, active_effect, zone_context)
      local status_id = "terrasphere_leftovers"
      helpers.AddStatusHooks(active_effect, self.id, status_id)
      active_effect.OnMapTurnEnds:Add(0, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereLeftovers",
        Serpent.line({ StatusID = status_id, Recovery = self.recovery, Turns = self.turns })))
    end,
  })
end

return group
