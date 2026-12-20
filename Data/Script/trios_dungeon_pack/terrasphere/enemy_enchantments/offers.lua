require 'trios_dungeon_pack.terrasphere.enemy_enchantments.enchants'
local checkpoint_offers = require 'trios_dungeon_pack.terrasphere.checkpoint_offers'
local offers = {}

function offers.GetForCheckpoint(test_ids)
  local state = SV.Terrasphere.EnemyEnchantments
  local checkpoint = SV.Terrasphere.CheckpointProgression
  if state.OfferCheckpoint ~= checkpoint then
    state.Seen = {}
    state.RerollCounts = {1}
    state.Offers = {}
    state.OfferCheckpoint = checkpoint
  end

  -- One column, with the initial offer and two successive rerolls.
  if #state.Offers == 0 or #state.Offers[1] > 1 then
    local ids = test_ids
    if not ids then
      local picked = checkpoint_offers.Get("Enemy")
      if #picked < 3 then return nil end
      ids = { picked[1].id, picked[2].id, picked[3].id }
    end
    state.Offers = { {ids[1]}, {ids[2]}, {ids[3]} }
    state.RerollCounts = {state.RerollCounts[1]}
  end

  local rows = {}
  for i, row in ipairs(state.Offers) do
    rows[i] = { EnemyEnchantmentRegistry:Get(row[1]) }
  end
  return rows
end

return offers
