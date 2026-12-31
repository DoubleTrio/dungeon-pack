require 'origin.common'
require 'origin.services.baseservice'
require 'trios_dungeon_pack.menu.EnchantmentListMainMenu'
-- Declare class RecruitTools
local EnchantTools = Class('EnchantTools', BaseService)
--[[---------------------------------------------------------------
    EnchantTools:initialize()
      EnchantTools class constructor
---------------------------------------------------------------]]
function EnchantTools:initialize()
    BaseService.initialize(self)
    PrintInfo('EnchantTools:initialize()')
end

--[[---------------------------------------------------------------
    EnchantTools:OnSaveLoad()
      When the Continue button is pressed this is called!
---------------------------------------------------------------]]
function EnchantTools:OnSaveLoad()
    print(string.format("Player Enchants: player=%d", EnchantmentRegistry._count))
    print(string.format("Enemy Enchants: player=%d", EnemyEnchantmentRegistry._count))
    
    local has_won = false;
    for member in luanet.each(_DATA.Save.ActiveTeam.Assembly) do
        local tbl = LTBL(member)

        if tbl.TerrasphereRoguelockeRunWon then
            -- remove the flag from the member
            tbl.TerrasphereRoguelockeRunWon = false;
            has_won = true;
        end
    end
    if has_won then
        SetAchievementStatusIfNeeded(CHALLENGER.id, AchievementStatus.Achieved)
    end
    if _ZONE.CurrentZoneID == "the_terrasphere" then
        InitializeAchievementListeners()
    else
        StopAchievementListeners()
    end
end

--[[---------------------------------------------------------------
    EnchantTools:OnAddMenu(menu)
      When a menu is about to be added to the menu stack this is called!
---------------------------------------------------------------]]
function EnchantTools:OnAddMenu(menu)
    local labels = RogueEssence.Menu.MenuLabel
    if _ZONE.CurrentZoneID ~= "the_terrasphere" then return end
    local in_dungeon = RogueEssence.GameManager.Instance.CurrentScene ==
        RogueEssence.Dungeon.DungeonScene.Instance
    if not menu:HasLabel() then return end

    local function add_enchants_choice(target_label, y_offset)
        local choice = RogueEssence.Menu.MenuTextChoice("Run Info", function()
            _MENU:AddMenu(EnchantmentListMainMenu:new(
                    menu.Bounds.Width + menu.Bounds.X, y_offset).menu,
                true)
        end, true, Color.White)
        local choices = menu:ExportChoices()
        local index = menu:GetChoiceIndexByLabel(target_label)
        choices:Insert(index, choice)
        menu:ImportChoices(choices)
    end

    local function disable_save()
        local choices = menu:ExportChoices()
        local index = menu:GetChoiceIndexByLabel(labels.MAIN_SAVE)
        -- guard: only touch the choice if the label was actually found
        if index >= 0 then
            choices[index].Enabled = false
            choices[index].Text.Color = Color.Red
            menu:ImportChoices(choices)
        end
    end

    if menu.Label == labels.MAIN_MENU and not in_dungeon then
        add_enchants_choice(labels.MAIN_OTHERS, 72)
        -- moved inside this branch: only disable save on the actual main menu
        disable_save()
    elseif menu.Label == labels.OTHERS_MENU and in_dungeon then
        add_enchants_choice(labels.OTH_SETTINGS, 60)
    end
end

--[[---------------------------------------------------------------
    EnchantTools:OnUpgrade()
      When version differences are found while loading a save this is called.
---------------------------------------------------------------]]
function EnchantTools:OnUpgrade() end

---Summary
-- Subscribe to all channels this service wants callbacks from
function EnchantTools:Subscribe(med)
    med:Subscribe("EnchantTools", EngineServiceEvents.DungeonSegmentStart, function()
        -- check the total turns to handle segments!
        if _DATA.Save.TotalTurns == 0 then
            SV.Terrasphere.Treasure = { Uses = 0 }
        end
    end)
    med:Subscribe("EnchantTools", EngineServiceEvents.LoadSavedData,
        function() self.OnSaveLoad(self) end)
    med:Subscribe("EnchantTools", EngineServiceEvents.AddMenu,
        function(_, args) self.OnAddMenu(self, args[0]) end)
    med:Subscribe("EnchantTools", EngineServiceEvents.UpgradeSave,
        function(_) self.OnUpgrade(self) end)
end

---Summary
-- un-subscribe to all channels this service subscribed to
function EnchantTools:UnSubscribe(_) end

---Summary
-- The update method is run as a coroutine for each services.
function EnchantTools:Update(_)
    --  while(true)
    --    coroutine.yield()
    --  end
end

-- Add our service
SCRIPT:AddService("EnchantTools", EnchantTools:new())
return EnchantTools
