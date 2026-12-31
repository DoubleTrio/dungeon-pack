local descriptions = require 'trios_dungeon_pack.terrasphere.descriptions'
local EnchantmentRarity = require 'trios_dungeon_pack.terrasphere.enchantments.rarities'
local helpers = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.helpers'
local group = {}

function group.Explode(add)
  add({
    id = "EXPLODE_ENEMY",
    name = "Explode",
    rarity = EnchantmentRarity.Common,
    description = "Enemies explode when fainting.",
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_aftermath")
    end,
  })
end

function group.HAX(add)
  add({
    id = "HAX_ENEMY",
    name = "HAX",
    rarity = EnchantmentRarity.Common,
    chance = 25,
    description = "Enemy attacks have a {chance} chance to inflict burn, paralysis, freeze, or poison.",
    description_vars = {
      chance = { field = "chance", format = "percent", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnHits:Add(5, RogueEssence.Dungeon.BattleScriptEvent("TerrasphereHAX",
        Serpent.line({ Chance = self.chance })))
    end,
  })
end

function group.HeavenlyBlessing(add)
  add({
    id = "HEAVENLY_BLESSING_ENEMY",
    name = "Heavenly Blessing",
    rarity = EnchantmentRarity.Common,
    description = "Enemy moves are twice as likely to trigger their additional effects.",
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_heavenly_blessing")
    end,
  })
end

function group.WeakPoint(add)
  add({
    id = "WEAK_POINT_ENEMY",
    name = "Weak Point",
    rarity = EnchantmentRarity.Common,
    description = "Enemies have an extra {crit} critical-hit chance",
    description_vars = { crit = { value = 25, format = "percent", color = PMDColor.Cyan } },
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_weak_point")
    end,
  })
end

function group.Vampirism(add)
  add({
    id = "VAMPIRISM_ENEMY",
    name = "Vampirism",
    rarity = EnchantmentRarity.Common,
    healing_by_checkpoint = { 0, 0, 25, 25, 50, 50 },
    get_healing_percent = function(self)
      return self.healing_by_checkpoint[SV.Terrasphere.CheckpointProgression + 1] or 0
    end,
    description = "Enemies recover {healing} of the damage they deal as HP",
    description_vars = {
      healing = {
        get = function(self, options)
          return descriptions.CheckpointProgression(self.healing_by_checkpoint, PMDColor.Red, options) .. "%"
        end,
        format = "text",
      },
    },
    get_progress_texts = function(self)
      return { "HP Recovery: " .. M_HELPERS.MakeColoredText(tostring(self:get_healing_percent()) .. "%", PMDColor.Red) }
    end,
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_vampirism")
    end,
  })
end

function group.Shortsighted(add)
  add({
    id = "SHORTSIGHTED_ENEMY",
    name = "Shortsighted",
    rarity = EnchantmentRarity.Common,
    description = "Your party's moves have {range} less range",
    description_vars = { range = { value = 1, format = "number", color = PMDColor.Red } },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("AddEnchantmentStatus", Serpent.line({
          EnchantmentID = self.id,
          StatusID = "terrasphere_shortsighted",
          ApplyToAll = true
        })))
    end,
  })
end

function group.Longsighted(add)
  add({
    id = "LONGSIGHTED_ENEMY",
    name = "Longsighted",
    rarity = EnchantmentRarity.Common,
    description = "The enemies' moves have {range} more range",
    description_vars = { range = { value = 1, format = "number", color = PMDColor.Red } },
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_longsighted")
    end,
  })
end

function group.ExtremelyMoody(add)
  add({
    id = "EXTREMELY_MOODY_ENEMY",
    name = "Extremely Moody",
    rarity = EnchantmentRarity.Common,
    stages = 3,
    description = "Each enemy starts with one random stat raised by {up} stages and another lowered by {down} stages.",
    description_vars = {
      up = { field = "stages", format = "number", color = PMDColor.Red },
      down = { field = "stages", format = "number", color = PMDColor.Cyan },
    },
    set_active_effects = function(self, active_effect, zone_context)
      local args = Serpent.line({ EnchantmentID = self.id, Stages = self.stages })
      active_effect.OnMapStarts:Add(2, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereExtremelyMoody", args))
      active_effect.OnTurnStarts:Add(2, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereExtremelyMoody", args))
    end,
  })
end

function group.StatsPadding(add)
  add({
    id = "STATS_PADDING_ENEMY",
    name = "Stats Padding",
    rarity = EnchantmentRarity.Common,
    chance = 30,
    description = "Enemies have a {chance} chance to gain random stat boosts based on their level",
    description_vars = { chance = { field = "chance", format = "percent" } },
    set_active_effects = function(self, active_effect, zone_context)
      local args = Serpent.line({ EnchantmentID = self.id, Chance = self.chance })
      active_effect.OnMapStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("BoostEnemyStats", args))
      active_effect.OnTurnStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("BoostEnemyStats", args))
    end,
  })
end

function group.Tactical(add)
  add({
    id = "TACTICAL_ENEMY",
    name = "Tactical",
    rarity = EnchantmentRarity.Common,
    chance = 30,
    description = "Enemies now have a {chance} that they become smarter their positioning and move choice",
    description_vars = { chance = { field = "chance", format = "percent" } },
    set_active_effects = function(self, active_effect, zone_context)
      local args = Serpent.line({ EnchantmentID = self.id, Chance = self.chance })
      active_effect.OnMapStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("UpgradeTactics", args))
      active_effect.OnTurnStarts:Add(2,
        RogueEssence.Dungeon.SingleCharScriptEvent("UpgradeTactics", args))
    end,
  })
end

function group.Hazer(add)
  add({
    id = "HAZER_ENEMY",
    name = "Hazer",
    rarity = EnchantmentRarity.Common,
    turns_between_haze = 100,
    description = "Every {turns} turns on a floor, Haze removes all stat changes from your party. Enemies are unaffected",
    description_vars = { turns = { field = "turns_between_haze", format = "number" } },
    get_progress_texts = function(self)
      local data = EnemyEnchantmentRegistry:GetData(self)
      local remaining = math.max(0, self.turns_between_haze - (data.Turns or 0))
      return { "Turns until Haze: " .. M_HELPERS.MakeColoredText(tostring(remaining), PMDColor.Cyan) }
    end,
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnMapStarts:Add(2, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereHazer",
        Serpent.line({ EnchantmentID = self.id, Reset = true })))
      active_effect.OnMapTurnEnds:Add(2, RogueEssence.Dungeon.SingleCharScriptEvent("TerrasphereHazer",
        Serpent.line({ EnchantmentID = self.id, Turns = self.turns_between_haze })))
    end,
  })
end

function group.HungerStrike(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "HUNGER_STRIKE_ENEMY",
    name = "Hunger Strike",
    description = "When enemies inflict damage with a move, the target loses 3 hunger points",
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_hunger_strike_enemy")
    end,
  })
end

function group.OnBeat(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "ON_BEAT_ENEMY",
    name = "On Beat",
    percent = 50,
    turns = 5,
    description = "Enemies deal {percent} more damage every {turns} {turns:plural:turn:turns}",
    description_vars = { percent = { field = "percent", format = "percent", color = PMDColor.Red }, turns = { field = "turns", format = "number" } },
    get_progress_texts = function(self)
      local turn = _ZONE.CurrentMap and _ZONE.CurrentMap.MapTurns or 0
      local remaining = self.turns - (turn % self.turns)
      return { "Until active: " .. M_HELPERS.MakeColoredText(tostring(remaining), PMDColor.Cyan) }
    end,
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_on_beat_enemy")
    end,
  })
end

function group.InYourWalls(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "IN_YOUR_WALLS_ENEMY",
    name = "In Your Walls",
    description = "Enemies can move through walls",
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnRefresh:Add(5,
        PMDC.Dungeon.FactionRefreshEvent(RogueEssence.Dungeon.Faction.Foe,
          PMDC.Dungeon.AddMobilityEvent(RogueEssence.Data.TerrainData.Mobility.Block)))
    end,
  })
end

-- function group.GangUp(add)
--   add({
--     rarity = EnchantmentRarity.Common,
--     id = "ON_BEAT_ENEMY",
--     name = "ON_BEAT_ENEMY",
--     description = "Enemies deal {chance} more damage every {turns} {turns:plural:turn:turns}",
--     description_vars = { chance = { field = "chance", format = "percent" }, turns = { field = "turns", format = "number" } },
--     set_active_effects = function(self, active_effect, zone_context)
--       helpers.AddStatusHooks(active_effect, self.id, "terrasphere_on_beat_enemy")
--     end,
--   })
-- end

function group.Overflow(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "OVERFLOW_ENEMY",
    name = "Overflow",
    description = "When an enemy is defeated, half the damage beyond its remaining HP is reflected back to the attacker",
    set_active_effects = function(self, active_effect, zone_context)
      helpers.AddStatusHooks(active_effect, self.id, "terrasphere_overflow")
    end,
  })
end

function group.Fear(add)
  add({
    rarity = EnchantmentRarity.Common,
    id = "FEAR_ENEMY",
    name = "Fear",
    chance = 20,
    fear_turns = 3,
    immunity_turns = 3,
    description = "Enemy attacks have a {chance} chance to make the target flee for {fear_turns} {fear_turns:plural:turn:turns}. When Fear ends, the target is immune to Fear for {immunity_turns} {immunity_turns:plural:turn:turns}.",
    description_vars = {
      fear_turns = { field = "fear_turns", format = "number" },
      immunity_turns = { field = "immunity_turns", format = "number" },
      chance = { field = "chance", format = "percent", color = PMDColor.Red },
    },
    set_active_effects = function(self, active_effect, zone_context)
      active_effect.OnHits:Add(5,
        RogueEssence.Dungeon.BattleScriptEvent("TerrasphereFearAttack", Serpent.line({ Chance = self.chance })))
    end,
  })
end

return group
