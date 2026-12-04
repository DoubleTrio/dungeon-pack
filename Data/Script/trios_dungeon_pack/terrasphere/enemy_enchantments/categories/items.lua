local EnchantmentRarity = require 'trios_dungeon_pack.terrasphere.enchantments.rarities'
local helpers = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.helpers'
local group = {}

function group.ContractedSatchel(add)
  ContractedSatchel = add({
    rarity = EnchantmentRarity.Common,
    tags = { "items" },
    name = "Contracted Satchel",
    id = "CONTRACTED_SATCHEL",
    bag_decrease = 8,
    description = "Decrease the bag size by {BagDecrease} for the duration of the dungeon",
    description_vars = {
      BagDecrease = { field = "bag_decrease", format = "number", color = PMDColor.Red },
    },
    offer_time = "beginning",
    apply = function(self)
      local old_amount = _ZONE.CurrentZone.BagSize
      _ZONE.CurrentZone.BagSize = math.max(0, old_amount - self.bag_decrease)

      UI:SetCenter(true)
      UI:WaitShowDialogue(string.format("Your team's bag size has decreased by %s! (%s -> %s)",
        M_HELPERS.MakeColoredText(tostring(old_amount - _ZONE.CurrentZone.BagSize), PMDColor.Red),
        M_HELPERS.MakeColoredText(tostring(old_amount), PMDColor.White),
        M_HELPERS.MakeColoredText(tostring(_ZONE.CurrentZone.BagSize), PMDColor.White)))
      UI:SetCenter(false)
      M_HELPERS.GiveInventoryItemsToPlayer({})
    end,

    get_progress_texts = function(self)
      return { "Current Bag Size: " .. M_HELPERS.MakeColoredText(tostring(_ZONE.CurrentZone.BagSize), PMDColor.Cyan) }
    end,
  })
end


return group
