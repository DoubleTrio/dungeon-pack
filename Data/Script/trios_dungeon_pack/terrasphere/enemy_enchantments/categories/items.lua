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


function group.StickySituation(add)
  add({
    rarity = EnchantmentRarity.Common,
    tags = { "items" },
    id = "STICKY_SITUATION_ENEMY",
    name = "Sticky Situation",
    chance = 30,
    description = "Non-sticky items picked have a {chance} chance to become sticky.",
    description_vars = {
      chance = { field = "chance", format = "percent", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnPickups:Add(-10, RogueEssence.Dungeon.ItemScriptEvent("TerrasphereStickySituation",
        Serpent.line({ Chance = self.chance })))
    end,
  })
end

function group.CursedItems(add)
  local curses = {
    "terrasphere_cursed_eye",
    "terrasphere_cursed_tooth",
    "terrasphere_cursed_feather",
    "terrasphere_cursed_skull",
    "terrasphere_cursed_fish",
    "terrasphere_cursed_ring",
    "terrasphere_cursed_concoction",
    "terrasphere_cursed_ball",
  }

  add({
    rarity = EnchantmentRarity.Common,
    tags = { "items" },
    name = "Cursed Items",
    id = "CURSED_ITEMS_ENEMY",
    amount = 3,
    description = "Add {amount} cursed items to your inventory",
    description_vars = {
      amount = { field = "amount", format = "number", color = PMDColor.Red },
    },
    can_apply = function(self)
      return M_HELPERS.CanMakeBagRoom(self.amount)
    end,
    apply = function(self)
      if not M_HELPERS.MakeBagRoom(self.amount) then
        UI:WaitShowDialogue("There is no room for three new curses!")
        return
      end
      local selected = GetRandomUnique(curses, self.amount)
      for _, id in ipairs(selected) do
        M_HELPERS.GiftItemToInventory(id, 1, "Fanfare/Note")
      end
    end,
    cleanup = function(self)
      local cursed = {}
      for _, id in ipairs(curses) do
        cursed[id] = true
        M_HELPERS.RemoveItemIDFromInventory(id)
      end

      local team = _DATA.Save.ActiveTeam
      for _, members in ipairs({ team.Players, team.Assembly }) do
        for member in luanet.each(members) do
          if cursed[member.EquippedItem.ID] then member:SilentDequipItem() end
          local data = LTBL(member)
          if data.CursedFishMove then
            data.CursedFishMove = nil
            member:RefreshTraits()
          end
        end
      end
    end,
  })
end

return group
