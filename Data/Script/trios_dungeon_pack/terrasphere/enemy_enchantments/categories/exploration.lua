local descriptions = require 'trios_dungeon_pack.terrasphere.descriptions'
local EnchantmentRarity = require 'trios_dungeon_pack.terrasphere.enchantments.rarities'
local MapCountDownStateType = luanet.import_type('RogueEssence.Dungeon.MapCountDownState')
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
    id = "HALF_TIME_ENEMY",
    name = "Mysterious Wind...",
    reduction_by_checkpoint = { 20, 20, 30, 30, 40, 50 },
    get_reduction_percent = function(self)
      return self.reduction_by_checkpoint[SV.Terrasphere.CheckpointProgression + 1]
    end,
    description = "The mysterious winds will start arriving after {reduction} fewer turns",
    description_vars = {
      reduction = {
        get = function(self, options)
          return descriptions.CheckpointProgression(self.reduction_by_checkpoint, PMDColor.Red, options) .. "%"
        end,
        format = "text",
      },
    },
    get_progress_texts = function(self)
      local map = _ZONE.CurrentMap
      local status = map.Status["somethings_stirring"]
      local remaining = status.StatusStates:Get(luanet.ctype(MapCountDownStateType)).Counter
      if remaining < 0 then return {} end
      return { "Turns remaining: " .. descriptions.Number(remaining, PMDColor.Cyan) }
    end,
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(5,
        RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereMysteriousWind",
          Serpent.line({ Reduction = self:get_reduction_percent() })))
    end,
  })
end

function group.TakeTheWheel(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "TAKE_THE_WHEEL_ENEMY",
    name = "Take the Wheel",
    turns = 20,
    description = "For the first {turns} turns of each floor, a mysterious force control your party...",
    description_vars = {
      turns = { field = "turns", format = "number", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(5,
        RogueEssence.Dungeon.SingleCharScriptEvent("ApplyPartyStatus",
          Serpent.line({ StatusID = "terrasphere_take_the_wheel", Turns = self.turns })))
    end,
    cleanup = function(self)
      -- for character in luanet.each(_DATA.Save.ActiveTeam.Players) do
      --   if character:GetStatusEffect("terrasphere_take_the_wheel") then
      --     TASK:WaitTask(character:RemoveStatusEffect("terrasphere_take_the_wheel", false))
      --   end
      --   RemoveScriptTactic(character, "TerrasphereTakeTheWheel")
      -- end
    end,
  })
end

function group.WatchYourStep(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "WATCH_YOUR_STEP_ENEMY",
    name = "Watch Your Step",
    description = "Traps are now hidden (except Wonder Tile)",
    trap_key = function(self, loc)
      return loc.X .. "," .. loc.Y
    end,
    restore_hidden_trap = function(self, effect)
      local locations = EnemyEnchantmentRegistry:GetData(self.id).HiddenTraps
      local key = self:trap_key(effect.TileLoc)
      local id = locations and locations[key]
      locations[key] = nil
      effect.ID = id
      effect.Revealed = true
      return true
    end,
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(-30, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereHideTraps", "{}"))
      active_effect.OnHitTiles:Add(-5, RogueEssence.Dungeon.BattleScriptEvent("TerrasphereHitHiddenTrap", "{}"))
    end,
  })
end

function group.Tempest(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "TEMPEST_ENEMY",
    name = "Tempest",
    min_turns = 30,
    max_turns = 50,
    warning = 5,
    distance = 8,
    description = "Every {min}-{max} turns, a gust blows all Pokémon in a random direction",
    description_vars = {
      min = { field = "min_turns", format = "number", color = PMDColor.Cyan },
      max = { field = "max_turns", format = "number", color = PMDColor.Cyan },
      -- distance = { field = "distance", format = "number", color = PMDColor.Red },
      -- warning = { field = "warning", format = "number", color = PMDColor.Cyan },
    },
    set_active_effects = function(self, active_effect, zone_context)
      local args = {
        EnchantmentID = self.id,
        MinTurns = self.min_turns,
        MaxTurns = self.max_turns,
        Warning = self.warning,
        Distance = self.distance,
      }
      active_effect.OnMapTurnEnds:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereTempest", Serpent.line(args)))
      args.Reset = true
      active_effect.OnMapStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereTempest", Serpent.line(args)))
    end,
  })
end

return group
