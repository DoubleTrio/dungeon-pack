local registry = require 'trios_dungeon_pack.terrasphere.registry'
require 'trios_dungeon_pack.terrasphere.enemy_enchantments.runtime'
local combat = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.categories.combat'
local survival = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.categories.survival'
local items = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.categories.items'
local exploration = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.categories.exploration'
local testing = require 'trios_dungeon_pack.terrasphere.enemy_enchantments.categories.testing'

registry.add(EnemyEnchantmentRegistry, combat.Overflow)
registry.add(EnemyEnchantmentRegistry, combat.Fear)
registry.add(EnemyEnchantmentRegistry, combat.Explode)
registry.add(EnemyEnchantmentRegistry, combat.HAX)
registry.add(EnemyEnchantmentRegistry, combat.HeavenlyBlessing)
registry.add(EnemyEnchantmentRegistry, combat.WeakPoint)
registry.add(EnemyEnchantmentRegistry, combat.Vampirism)
registry.add(EnemyEnchantmentRegistry, combat.Shortsighted)
registry.add(EnemyEnchantmentRegistry, combat.Longsighted)
registry.add(EnemyEnchantmentRegistry, combat.ExtremelyMoody)
registry.add(EnemyEnchantmentRegistry, combat.StatsPadding)
registry.add(EnemyEnchantmentRegistry, combat.Tactical)
registry.add(EnemyEnchantmentRegistry, combat.Hazer)
registry.add(EnemyEnchantmentRegistry, combat.OnBeat)
registry.add(EnemyEnchantmentRegistry, combat.HungerStrike)
registry.add(EnemyEnchantmentRegistry, survival.Leftovers)
registry.add(EnemyEnchantmentRegistry, survival.WasteAway)
registry.add(EnemyEnchantmentRegistry, exploration.Tempest)
registry.add(EnemyEnchantmentRegistry, exploration.WatchYourStep)
registry.add(EnemyEnchantmentRegistry, exploration.Obfuscation)
registry.add(EnemyEnchantmentRegistry, exploration.MysteriousWind)
registry.add(EnemyEnchantmentRegistry, exploration.TakeTheWheel)
registry.add(EnemyEnchantmentRegistry, combat.InYourWalls)
registry.add(EnemyEnchantmentRegistry, items.StickySituation)
registry.add(EnemyEnchantmentRegistry, items.ContractedSatchel)
registry.add(EnemyEnchantmentRegistry, items.CursedItems)
registry.add(EnemyEnchantmentRegistry, testing.Test2)
registry.add(EnemyEnchantmentRegistry, testing.Test3)
registry.add(EnemyEnchantmentRegistry, testing.Test4)
registry.add(EnemyEnchantmentRegistry, testing.Test5)
registry.add(EnemyEnchantmentRegistry, testing.Test6)
