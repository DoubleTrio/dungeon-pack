require 'trios_dungeon_pack.menu.ItemViewMenu'
require 'trios_dungeon_pack.terrasphere.enemy_enchantments.enchants'
local keywords = require 'trios_dungeon_pack.terrasphere.keywords'
-- -----------------------------------------------
-- Enchantment List Main Menu
-- -----------------------------------------------



local function collection_status(id, collection)
  local status = (collection or SV.Terrasphere.Enchantments.Collection)[id] or EnchantmentStatus.NotSeen
  if GAME:InRogueMode() then return math.max(status, EnchantmentStatus.Seen) end
  return status
end

local function GetTextAndColorBasedOnStatus(enchantment_id, seen_text, collection)
  local text_color = PMDColor.Gray
  local text = "???"

  local seen_status = collection_status(enchantment_id, collection)

  if seen_status == EnchantmentStatus.Seen then
    text = seen_text
  elseif seen_status == EnchantmentStatus.Selected or seen_status == EnchantmentStatus.SelectedAndWon then
    text_color = PMDColor.White
    text = seen_text
  end

  return {
    text = text,
    color = text_color
  }
end

local function GetTextAndColorBasedOnStatusAchievement(achievement_id, seen_text)
  local text_color = PMDColor.Gray

  local achievement_status = SV.Terrasphere.Achievements.Statuses[achievement_id] or AchievementStatus.Visible

  if achievement_status == AchievementStatus.Visible then
  elseif achievement_status == AchievementStatus.Achieved then
    text_color = PMDColor.Cyan
  end

  return {
    color = text_color
  }
end

local function achievement_generate_menu_text(achievement_id)
  local achievement = AchievementRegistry:Get(achievement_id)

  local achievement_status = SV.Terrasphere.Achievements.Statuses[achievement_id] or AchievementStatus.Visible

  local status_info = GetTextAndColorBasedOnStatusAchievement(achievement_id, achievement.name)

  local text_color = status_info.color
  local text = achievement.name

  if achievement_status == AchievementStatus.Achieved then
    text = PMDSpecialCharacters.Star .. " " .. text
  end

  local text_name = RogueEssence.Menu.MenuText(
    M_HELPERS.MakeColoredText(text, text_color),
    RogueElements.Loc(2, 1),
    Color.White
  )

  return text_name
end


local function achievement_update_description_summary(achievement_id, menu, origin, menuWidth)
  local achievement = AchievementRegistry:Get(achievement_id)
  local seen_status = SV.Terrasphere.Achievements.Statuses[achievement_id] or AchievementStatus.Visible
  local status_info = GetTextAndColorBasedOnStatusAchievement(achievement_id, achievement.name)

  local text_color = status_info.color

  local GraphicsManager = RogueEssence.Content.GraphicsManager

  menu.Elements:Clear()

  local y_offset = 10

  local text = achievement.name

  if seen_status == AchievementStatus.Achieved then
    text = PMDSpecialCharacters.Star .. " " .. text
  end

  local name = RogueEssence.Menu.DialogueText(
    M_HELPERS.MakeColoredText(text, text_color),
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(menu.Bounds.Width, y_offset + 6)
    ),
    12
  )

  y_offset = y_offset + 12

  local divider = RogueEssence.Menu.MenuDivider(
    RogueElements.Loc(10, y_offset),
    menu.Bounds.Width - 20
  )

  y_offset = y_offset + 4

  local description = M_HELPERS.MakeColoredText("???", text_color)

  if seen_status ~= AchievementStatus.Hidden then
    description = achievement:get_description()
  end

  local desc = RogueEssence.Menu.DialogueText(
    description,
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(menu.Bounds.Width - 20, 200)
    ),
    12
  )

  y_offset = y_offset + desc:GetTextSize().Y

  menu.Bounds = RogueElements.Rect.FromPoints(
    RogueElements.Loc(origin.X + menuWidth + 2, origin.Y),
    RogueElements.Loc(
      GraphicsManager.ScreenWidth - 16,
      origin.Y + y_offset + 6
    )
  )

  menu.Elements:Add(name)
  menu.Elements:Add(divider)
  menu.Elements:Add(desc)
end


local function collection_generate_menu_text(enchantment_id, registry, collection)
  local enchantment = (registry or EnchantmentRegistry):Get(enchantment_id)
  local seen_status = collection_status(enchantment_id, collection)


  local status_info = GetTextAndColorBasedOnStatus(enchantment_id, enchantment.name, collection)

  local text_color = status_info.color
  local text = status_info.text
  local color = Color.White

  if seen_status == EnchantmentStatus.SelectedAndWon then
    text = PMDSpecialCharacters.Star .. " " .. text
  end

  local text_name = RogueEssence.Menu.MenuText(M_HELPERS.MakeColoredText(text, text_color), RogueElements.Loc(2, 1), color)

  return text_name
end
     

local function collection_update_description_summary(enchantment_id, menu, origin, menuWidth, registry, collection)
  local enchantment = (registry or EnchantmentRegistry):Get(enchantment_id)
  local seen_status = collection_status(enchantment_id, collection)
  local status_info = GetTextAndColorBasedOnStatus(enchantment_id, enchantment.name, collection)
  local text_color = status_info.color
  local GraphicsManager = RogueEssence.Content.GraphicsManager

  menu.Elements:Clear()

  local y_offset = 10

  local text = status_info.text

  if seen_status == EnchantmentStatus.SelectedAndWon then
    text = PMDSpecialCharacters.Star .. " " .. text
  end

  local name = RogueEssence.Menu.DialogueText(
    M_HELPERS.MakeColoredText(text, text_color),
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(menu.Bounds.Width, y_offset + 6)
    ),
    12
  )

  y_offset = y_offset + 12

  local divider = RogueEssence.Menu.MenuDivider(
    RogueElements.Loc(10, y_offset),
    menu.Bounds.Width - 20
  )

  y_offset = y_offset + 4

  local description = M_HELPERS.MakeColoredText("???", text_color)

  if seen_status ~= EnchantmentStatus.NotSeen then
    description = keywords.GetDescription(enchantment, { collection = true })
  end

  local desc = RogueEssence.Menu.DialogueText(
    description,
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(menu.Bounds.Width - 20, 200)
    ),
    12
  )

  y_offset = y_offset + desc:GetTextSize().Y

  menu.Bounds = RogueElements.Rect.FromPoints(
    RogueElements.Loc(origin.X + menuWidth + 2, origin.Y),
    RogueElements.Loc(
      GraphicsManager.ScreenWidth - 16,
      origin.Y + y_offset + 6
    )
  )

  menu.Elements:Add(name)
  menu.Elements:Add(divider)
  menu.Elements:Add(desc)
end

local function selection_generate_menu_text(enchantment_id, registry)
  local enchantment = (registry or EnchantmentRegistry):Get(enchantment_id)
  local color = Color.White
  local text_name = RogueEssence.Menu.MenuText(M_HELPERS.MakeColoredText(enchantment.name, PMDColor.White), RogueElements.Loc(2, 1), color)

  return text_name
end

local function selection_update_description_summary(enchantment_id, menu, origin, menuWidth, registry)
  local GraphicsManager = RogueEssence.Content.GraphicsManager
  local enchantment = (registry or EnchantmentRegistry):Get(enchantment_id)
  local additional_texts = enchantment:get_progress_texts()

  menu.Elements:Clear()


  local y_offset = 10

  local name = RogueEssence.Menu.DialogueText(
    M_HELPERS.MakeColoredText(enchantment.name, PMDColor.White),
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(menu.Bounds.Width, y_offset + 6)
    ),
    12
  )

  y_offset = y_offset + 12

  local divider = RogueEssence.Menu.MenuDivider(
    RogueElements.Loc(10, y_offset),
    menu.Bounds.Width - 20
  )

  y_offset = y_offset + 4

  local finalWidth = GraphicsManager.ScreenWidth - 16 - (origin.X + menuWidth + 2)

  local desc = RogueEssence.Menu.DialogueText(
    keywords.GetDescription(enchantment),
    RogueElements.Rect(
      RogueElements.Loc(12, y_offset),
      RogueElements.Loc(finalWidth - 20, 200)
    ),
    12
  )

  y_offset = y_offset + desc:GetTextSize().Y

  menu.Bounds = RogueElements.Rect.FromPoints(
    RogueElements.Loc(origin.X + menuWidth + 2, origin.Y),
    RogueElements.Loc(
      GraphicsManager.ScreenWidth - 16,
      origin.Y + y_offset + (additional_texts and #additional_texts or 0) * 12 + 16
    )
  )


  menu.Elements:Add(name)
  menu.Elements:Add(divider)
  menu.Elements:Add(desc)

  if additional_texts then
    for _, text in ipairs(additional_texts) do
      y_offset = y_offset + 12
      local additional = RogueEssence.Menu.DialogueText(
        text,
        RogueElements.Rect(
          RogueElements.Loc(12, y_offset),
          RogueElements.Loc(menu.Bounds.Width - 20, y_offset + 6)
        ),
        12
      )
      menu.Elements:Add(additional)
    end
  end
end




EnchantmentListMainMenu = Class('EnchantmentListMainMenu')
EnchantmentListMainMenu.static = {}
EnchantmentListMainMenu.static.width = 70
-- EnchantmentListMainMenu.static.options =  {"Active Enchants", "Enchant Collection", "AAAA"}

function EnchantmentListMainMenu:initialize(x, y)
    assert(self, "EnchantmentListMainMenu:initialize(): self is nil!")
    self.static = EnchantmentListMainMenu.static

    self.optionsList = self:generate_options()
    self.menu = RogueEssence.Menu.ScriptableSingleStripMenu(x, y, self.static.width, self.optionsList, 0, function() _GAME:SE("Menu/Cancel"); _MENU:RemoveMenu() end)
end

function EnchantmentListMainMenu:openEnchantmentCategory(collection)
  local function openPlayer()
    local ids = SV.Terrasphere.Enchantments.Selected
    local generate = function(id) return selection_generate_menu_text(id) end
    local summary = selection_update_description_summary
    if collection then
      ids = {}
      for id in pairs(EnchantmentRegistry._registry) do table.insert(ids, id) end
      table.sort(ids)
      generate = function(id) return collection_generate_menu_text(id) end
      summary = collection_update_description_summary
    end
    _MENU:AddMenu(ItemViewMenu:new("Player Enchants", ids, generate, summary).menu, false)
  end

  local function openEnemy()
    local ids = collection and EnemyEnchantmentRegistry:GetIDOrdered()
      or SV.Terrasphere.EnemyEnchantments.Selected
    _MENU:AddMenu(ItemViewMenu:new("Enemy Enchants", ids,
      function(id)
        if collection then return collection_generate_menu_text(id, EnemyEnchantmentRegistry, SV.Terrasphere.EnemyEnchantments.Collection) end
        return selection_generate_menu_text(id, EnemyEnchantmentRegistry)
      end,
      function(id, menu, origin, width)
        if collection then
          collection_update_description_summary(id, menu, origin, width, EnemyEnchantmentRegistry, SV.Terrasphere.EnemyEnchantments.Collection)
        else
          selection_update_description_summary(id, menu, origin, width, EnemyEnchantmentRegistry)
        end
      end).menu, false)
  end

  local choices = {
    {"Player", collection or #SV.Terrasphere.Enchantments.Selected > 0, openPlayer},
    {"Enemy", collection or #SV.Terrasphere.EnemyEnchantments.Selected > 0, openEnemy},
  }
  local bounds = self.menu.Bounds
  local x = bounds.X + bounds.Width
  local width = RogueEssence.Content.GraphicsManager.ScreenWidth - x
  local submenu = RogueEssence.Menu.ScriptableSingleStripMenu(x, bounds.Y, width, choices, 0,
    function() _GAME:SE("Menu/Cancel"); _MENU:RemoveMenu() end)
  _MENU:AddMenu(submenu, true)
end

function EnchantmentListMainMenu:generate_options()
  M_HELPERS.UpgradeVariables()
  return {
    {"Active Enchants", #SV.Terrasphere.Enchantments.Selected > 0 or #SV.Terrasphere.EnemyEnchantments.Selected > 0, function() self:openEnchantmentCategory(false) end},
    {"Enchant Collection", true, function() self:openEnchantmentCategory(true) end},
    {"Achievements", true, function()
      _MENU:AddMenu(ItemViewMenu:new("Achievements", AchievementRegistry:GetIDOrdered(),
        achievement_generate_menu_text, achievement_update_description_summary).menu, false)
    end},
  }
end

function EnchantmentListMainMenu:choose(index)

    -- if index == 1 then
    --     if RogueEssence.GameManager.Instance.CurrentScene == RogueEssence.Dungeon.DungeonScene.Instance then
    --         local map = RECRUIT_LIST.getCurrentMap()
    --         local zone = map.zone
    --         local segment = map.segment
    --         _MENU:AddMenu(RecruitmentListMenu:new("Recruitment List", zone, segment).menu, false)
    --     else
    --         _MENU:AddMenu(RecruitListDungeonMenu:new().menu, false)
    --     end
    -- elseif index == 4 then
    --     _MENU:AddMenu(RecruitListSettingsMenu:new(self.menu).menu, true)
    -- else
    --     _MENU:AddMenu(MultiPageTextMenu:new(index-1).menu, false)
    -- end
end




-- require 'origin.common'
-- require 'origin.services.baseservice'
-- require 'trios_dungeon_pack.menu.EnchantmentViewMenu'

-- --Declare class MenuTools
-- local MenuTools = Class('MenuTools', BaseService)




-- --[[---------------------------------------------------------------
--     MenuTools:initialize()
--       MenuTools class constructor
-- ---------------------------------------------------------------]]
-- function MenuTools:initialize()
--   BaseService.initialize(self)

-- end

-- --[[---------------------------------------------------------------
--     MenuTools:__gc()
--       MenuTools class gc method
--       Essentially called when the garbage collector collects the service.
-- 	  TODO: Currently causes issues.  debug later.
--   ---------------------------------------------------------------]]
-- --function MenuTools:__gc()
-- --  PrintInfo('****************MenuTools:__gc()')
-- --end



-- --[[---------------------------------------------------------------
--     MenuTools:OnMenuButtonPressed()
--       When the main menu button is pressed or the main menu should be enabled this is called!
--       This is called as a coroutine.
-- ---------------------------------------------------------------]]
-- function MenuTools:OnMenuButtonPressed()
--   if MenuTools.MainMenu == nil then
--     MenuTools.MainMenu = RogueEssence.Menu.MainMenu()
--   end
  
--   MenuTools.MainMenu:SetupChoices()
  
--   if _ZONE.CurrentZoneID == "the_terrasphere" then


--     local enchant_count = #SV.Terrasphere.Enchantments.Selected
--     local has_enchants = enchant_count > 0

--     local enchant_color = Color.Red
--     if enchant_count > 0 then
--       enchant_color = Color.White
--     end 
    
--     if RogueEssence.GameManager.Instance.CurrentScene == RogueEssence.Dungeon.DungeonScene.Instance then
--       MenuTools.MainMenu.Choices:RemoveAt(5)
--       MenuTools.MainMenu.Choices:Insert(5, RogueEssence.Menu.MenuTextChoice("Others", function () _MENU:AddMenu(MenuTools:CustomDungeonOthersMenu(), false) end))
--     else

--       MenuTools.MainMenu.Choices:Insert(4, RogueEssence.Menu.MenuTextChoice("Enchants", function () _MENU:AddMenu(EnchantmentViewMenu:new("Enchantments", SV.Terrasphere.Enchantments.Selected, selection_generate_menu_text, selection_update_description_summary).menu, false) end, has_enchants, enchant_color))

--       local collection = {}

--       local data = EnchantmentRegistry._registry
--       for k, _ in pairs(data) do
--         table.insert(collection, k)
--       end

--       table.sort(collection)

--       MenuTools.MainMenu.Choices:Insert(5, RogueEssence.Menu.MenuTextChoice("Collection", function () _MENU:AddMenu(EnchantmentViewMenu:new("All Enchants", collection, collection_generate_menu_text, collection_update_description_summary).menu, false) end, true, Color.White))
--     end
--   end
 
--   MenuTools.MainMenu:SetupTitleAndSummary()

  
--   MenuTools.MainMenu:InitMenu()
--   TASK:WaitTask(_MENU:ProcessMenuCoroutine(MenuTools.MainMenu))
-- end



-- function MenuTools:CustomDungeonOthersMenu()
--     local menu = RogueEssence.Menu.OthersMenu()
--     menu:SetupChoices();

--     local enchant_count = #SV.Terrasphere.Enchantments.Selected
--     local has_enchants = enchant_count > 0

--     local enchant_color = Color.Red
--     if enchant_count > 0 then
--       enchant_color = Color.White
--     end 
    
-- 	if RogueEssence.GameManager.Instance.CurrentScene == RogueEssence.Dungeon.DungeonScene.Instance then
-- 		menu.Choices:Insert(1, RogueEssence.Menu.MenuTextChoice("Enchants", function () _MENU:AddMenu(EnchantmentViewMenu:new("Enchantments", SV.Terrasphere.Enchantments.Selected, selection_generate_menu_text, selection_update_description_summary).menu, false) end, has_enchants, enchant_color))

--     local collection = {}

--     local data = EnchantmentRegistry._registry
--     for k, _ in pairs(data) do
--       table.insert(collection, k)
--     end

--     table.sort(collection)
--     menu.Choices:Insert(2, RogueEssence.Menu.MenuTextChoice("Collection", function () _MENU:AddMenu(EnchantmentViewMenu:new("All Enchants", collection, collection_generate_menu_text, collection_update_description_summary).menu, false) end, true, Color.White))
-- 	end
-- 	menu:InitMenu();
--     return menu
-- end


-- ---Summary
-- -- Subscribe to all channels this service wants callbacks from
-- function MenuTools:Subscribe(med)
--   med:Subscribe("MenuTools", EngineServiceEvents.MenuButtonPressed, function() self.OnMenuButtonPressed() end )
-- end

-- ---Summary
-- -- un-subscribe to all channels this service subscribed to
-- function MenuTools:UnSubscribe(med)
-- end


-- --Add our service
-- SCRIPT:AddService("MenuTools", MenuTools:new())

-- return MenuTools

