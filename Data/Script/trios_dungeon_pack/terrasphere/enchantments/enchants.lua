local registry = require 'trios_dungeon_pack.terrasphere.registry'
require 'trios_dungeon_pack.terrasphere.enchantments.runtime'

local items = require 'trios_dungeon_pack.terrasphere.enchantments.categories.items'
local survival = require 'trios_dungeon_pack.terrasphere.enchantments.categories.survival'
local choices = require 'trios_dungeon_pack.terrasphere.enchantments.categories.choices'
local party = require 'trios_dungeon_pack.terrasphere.enchantments.categories.party'
local combat = require 'trios_dungeon_pack.terrasphere.enchantments.categories.combat'
local economy = require 'trios_dungeon_pack.terrasphere.enchantments.categories.economy'
local exploration = require 'trios_dungeon_pack.terrasphere.enchantments.categories.exploration'
local type_master = require 'trios_dungeon_pack.terrasphere.enchantments.categories.type_master'
local tarot = require 'trios_dungeon_pack.terrasphere.enchantments.categories.tarot'
local quests = require 'trios_dungeon_pack.terrasphere.enchantments.categories.quests'

registry.add(EnchantmentRegistry, choices.MysteryEnchant)
registry.add(EnchantmentRegistry, choices.TwoForOne)

registry.add(EnchantmentRegistry, combat.DraconianDefience)
registry.add(EnchantmentRegistry, combat.HandsTied)
registry.add(EnchantmentRegistry, combat.Rationalize)
registry.add(EnchantmentRegistry, combat.Tempo)
registry.add(EnchantmentRegistry, combat.Marksman)
registry.add(EnchantmentRegistry, combat.FreezeTag)

registry.add(EnchantmentRegistry, economy.LooseChange)
registry.add(EnchantmentRegistry, economy.RainingGold)
registry.add(EnchantmentRegistry, economy.Shopper)
registry.add(EnchantmentRegistry, economy.TheBubble)
registry.add(EnchantmentRegistry, economy.TravelingMerchant)
registry.add(EnchantmentRegistry, economy.TreasureHunt)

registry.add(EnchantmentRegistry, exploration.SightSeer)
registry.add(EnchantmentRegistry, exploration.Illuminate)

registry.add(EnchantmentRegistry, items.BerryNutritious)
registry.add(EnchantmentRegistry, items.ExpandedSatchel)
registry.add(EnchantmentRegistry, items.JeweledBug)
registry.add(EnchantmentRegistry, items.PandorasItems)
registry.add(EnchantmentRegistry, items.PlantYourSeeds)
registry.add(EnchantmentRegistry, items.Randorb)
registry.add(EnchantmentRegistry, items.StackOfPlates)
registry.add(EnchantmentRegistry, items.SticksAndStones)
registry.add(EnchantmentRegistry, items.SupplyDrop)
registry.add(EnchantmentRegistry, items.YourAWizard)

registry.add(EnchantmentRegistry, party.ATrueLeader)
registry.add(EnchantmentRegistry, party.MoralSupport)
registry.add(EnchantmentRegistry, party.Protagonist)
registry.add(EnchantmentRegistry, party.Puppeteer)
registry.add(EnchantmentRegistry, party.TeamBuilding)

registry.add(EnchantmentRegistry, quests.QuestMaster)

registry.add(EnchantmentRegistry, survival.CalmTheStorm)
registry.add(EnchantmentRegistry, survival.HungerStrike)
registry.add(EnchantmentRegistry, survival.Minimalist)
registry.add(EnchantmentRegistry, survival.PressureCooker)
registry.add(EnchantmentRegistry, survival.ThreadsOfLife)
registry.add(EnchantmentRegistry, survival.TrapTripper)
registry.add(EnchantmentRegistry, survival.TreadingThrough)

registry.add(EnchantmentRegistry, tarot.TarotCards)

registry.add(EnchantmentRegistry, type_master.TypeMaster)
