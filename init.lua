local S = core.get_translator(core.get_current_modname())

local healing_sounds = {}
local satiation_sounds = {}
local sound_check_timer = 0
local memorial_sounds_disabled = {}

local infotext_lag_block =
  S("Show this around town to show you love the original Just Test. REMEMBER THE TEST.") ..
  " Lag, " ..
  S("This is a dedication block to your ideas, your server, and you.") ..
  " My skuchayem i lyubyat vas. " ..
  S("WE MISS AND LOVE YOU!")

local function start_memorial_timer(pos)
  local timer = core.get_node_timer(pos)
  if not timer:is_started() then
    timer:start(2.0)
  end
end

---------------------------------------
-- Lag Block
---------------------------------------
core.register_node("jc_memorial_blocks:lag_block", {
  description = infotext_lag_block,
  short_description = infotext_lag_block,
  tiles = {"default_water.png^treeprop.png^heart.png"},
  is_ground_content = false,
  walkable = false,
  light_source = core.LIGHT_MAX,
  groups = {immortal=1, cracky=1, not_in_creative_inventory = 1},
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", infotext_lag_block)
  end,
  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", infotext_lag_block)
  end,
})

---------------------------------------
-- 2025 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2025", {
  description = S("2025 Memorial Block"),
  short_description = S("2025 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2025_top.png",
    "jc_memorial_blocks_2025_bottom.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2025 Memorial Block"))
    start_memorial_timer(pos)
  end,

  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2025 Memorial Block"))
    start_memorial_timer(pos)
  end,

  -- Healing effect when player is nearby
  on_timer = function(pos, elapsed)
    for _, player in ipairs(core.get_connected_players()) do
      local ppos = player:get_pos()
      if vector.distance(pos, ppos) <= 1.2 then
        -- Heal player
        local hp = player:get_hp()
        if hp < 20 then
          player:set_hp(math.min(20, hp + 1))
        end

        -- Healing particles near player
        core.add_particlespawner({
          amount = 3,
          time = 1.8,
          minpos = vector.subtract(ppos, {x=0.4, y=0.4, z=0.4}),
          maxpos = vector.add(ppos, {x=0.4, y=1.0, z=0.4}),
          minvel = {x=-0.1, y=0.1, z=-0.1},
          maxvel = {x=0.1, y=0.35, z=0.1},
          minacc = {x=0, y=-0.05, z=0},
          maxacc = {x=0, y=0.1, z=0},
          minexptime = 2,
          maxexptime = 3.5,
          minsize = 2.5,
          maxsize = 5,
          texture = "heart.png^[colorize:#66ff66:180",
          glow = 12,
        })
      end
    end
    return true  -- Repeat timer
  end,
})

---------------------------------------
-- 2026 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2026", {
  description = S("2026 Memorial Block"),
  short_description = S("2026 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2026_top.png",
    "jc_memorial_blocks_2026_bottom.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2026 Memorial Block"))
    start_memorial_timer(pos)
  end,

  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2026 Memorial Block"))
    start_memorial_timer(pos)
  end,

  -- Hunger effect when player is nearby
  on_timer = function(pos, elapsed)
    for _, player in ipairs(core.get_connected_players()) do
      local ppos = player:get_pos()
      if vector.distance(pos, ppos) <= 1.2 then
        -- Feed player
        local name = player:get_player_name()
        if hbhunger and hbhunger.hunger[name] then
          hbhunger.hunger[name] = math.min(hbhunger.SAT_MAX, hbhunger.hunger[name] + 1)
          hbhunger.set_hunger_raw(player)
        end

        -- Hunger particles near player
        core.add_particlespawner({
          amount = 3,
          time = 1.8,
          minpos = vector.subtract(ppos, {x=0.4, y=0.4, z=0.4}),
          maxpos = vector.add(ppos, {x=0.4, y=1.0, z=0.4}),
          minvel = {x=-0.1, y=0.1, z=-0.1},
          maxvel = {x=0.1, y=0.35, z=0.1},
          minacc = {x=0, y=-0.05, z=0},
          maxacc = {x=0, y=0.1, z=0},
          minexptime = 2,
          maxexptime = 3.5,
          minsize = 2.5,
          maxsize = 5,
          texture = "farming_bread.png^[colorize:#FFEE88:200",
          glow = 12,
        })
      end
    end
    return true
  end,
})

core.register_globalstep(function(dtime)
  sound_check_timer = sound_check_timer + dtime
  if sound_check_timer < 1 then
    return
  end
  sound_check_timer = 0

  for _, player in ipairs(core.get_connected_players()) do
    local name = player:get_player_name()
    local ppos = player:get_pos()

    local found_2025 = false
    local found_2026 = false

    local meta = player:get_meta()local S = core.get_translator(core.get_current_modname())

local healing_sounds = {}
local satiation_sounds = {}
local sound_check_timer = 0
local memorial_sounds_disabled = {}

local infotext_lag_block =
  S("Show this around town to show you love the original Just Test. REMEMBER THE TEST.") ..
  " Lag, " ..
  S("This is a dedication block to your ideas, your server, and you.") ..
  " My skuchayem i lyubyat vas. " ..
  S("WE MISS AND LOVE YOU!")

local function start_memorial_timer(pos)
  local timer = core.get_node_timer(pos)
  if not timer:is_started() then
    timer:start(2.0)
  end
end

---------------------------------------
-- Lag Block
---------------------------------------
core.register_node("jc_memorial_blocks:lag_block", {
  description = infotext_lag_block,
  short_description = infotext_lag_block,
  tiles = {"default_water.png^treeprop.png^heart.png"},
  is_ground_content = false,
  walkable = false,
  light_source = core.LIGHT_MAX,
  groups = {immortal=1, cracky=1, not_in_creative_inventory = 1},
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", infotext_lag_block)
  end,
  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", infotext_lag_block)
  end,
})

---------------------------------------
-- 2025 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2025", {
  description = S("2025 Memorial Block"),
  short_description = S("2025 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2025_top.png",
    "jc_memorial_blocks_2025_bottom.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
    "jc_memorial_blocks_2025_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2025 Memorial Block"))
    start_memorial_timer(pos)
  end,

  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2025 Memorial Block"))
    start_memorial_timer(pos)
  end,

  -- Healing effect when player is nearby
  on_timer = function(pos, elapsed)
    for _, player in ipairs(core.get_connected_players()) do
      local ppos = player:get_pos()
      if vector.distance(pos, ppos) <= 1.2 then
        -- Heal player
        local hp = player:get_hp()
        if hp < 20 then
          player:set_hp(math.min(20, hp + 1))
        end

        -- Healing particles near player
        core.add_particlespawner({
          amount = 3,
          time = 1.8,
          minpos = vector.subtract(ppos, {x=0.4, y=0.4, z=0.4}),
          maxpos = vector.add(ppos, {x=0.4, y=1.0, z=0.4}),
          minvel = {x=-0.1, y=0.1, z=-0.1},
          maxvel = {x=0.1, y=0.35, z=0.1},
          minacc = {x=0, y=-0.05, z=0},
          maxacc = {x=0, y=0.1, z=0},
          minexptime = 2,
          maxexptime = 3.5,
          minsize = 2.5,
          maxsize = 5,
          texture = "heart.png^[colorize:#66ff66:180",
          glow = 12,
        })
      end
    end
    return true  -- Repeat timer
  end,
})

---------------------------------------
-- 2026 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2026", {
  description = S("2026 Memorial Block"),
  short_description = S("2026 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2026_top.png",
    "jc_memorial_blocks_2026_bottom.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
    "jc_memorial_blocks_2026_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2026 Memorial Block"))
    start_memorial_timer(pos)
  end,

  on_punch = function(pos)
    local meta = core.get_meta(pos)
    meta:set_string("infotext", S("2026 Memorial Block"))
    start_memorial_timer(pos)
  end,

  -- Hunger effect when player is nearby
  on_timer = function(pos, elapsed)
    for _, player in ipairs(core.get_connected_players()) do
      local ppos = player:get_pos()
      if vector.distance(pos, ppos) <= 1.2 then
        -- Feed player
        local name = player:get_player_name()
        if hbhunger and hbhunger.hunger[name] then
          hbhunger.hunger[name] = math.min(hbhunger.SAT_MAX, hbhunger.hunger[name] + 1)
          hbhunger.set_hunger_raw(player)
        end

        -- Hunger particles near player
        core.add_particlespawner({
          amount = 3,
          time = 1.8,
          minpos = vector.subtract(ppos, {x=0.4, y=0.4, z=0.4}),
          maxpos = vector.add(ppos, {x=0.4, y=1.0, z=0.4}),
          minvel = {x=-0.1, y=0.1, z=-0.1},
          maxvel = {x=0.1, y=0.35, z=0.1},
          minacc = {x=0, y=-0.05, z=0},
          maxacc = {x=0, y=0.1, z=0},
          minexptime = 2,
          maxexptime = 3.5,
          minsize = 2.5,
          maxsize = 5,
          texture = "farming_bread.png^[colorize:#FFEE88:200",
          glow = 12,
        })
      end
    end
    return true
  end,
})

core.register_globalstep(function(dtime)
  sound_check_timer = sound_check_timer + dtime
  if sound_check_timer < 1 then
    return
  end
  sound_check_timer = 0

  for _, player in ipairs(core.get_connected_players()) do
    local name = player:get_player_name()
    local ppos = player:get_pos()

    local found_2025 = false
    local found_2026 = false

    local meta = player:get_meta()

    if meta:get_string("memorial_sounds") == "off" then
      if healing_sounds[name] then
        core.sound_stop(healing_sounds[name])
        healing_sounds[name] = nil
      end

      if satiation_sounds[name] then
        core.sound_stop(satiation_sounds[name])
        satiation_sounds[name] = nil
      end

      goto continue
    end

    -- Search the same area that the block effects use
    for x = -1, 1 do
      for y = -1, 1 do
        for z = -1, 1 do
          local pos = {
            x = math.floor(ppos.x) + x,
            y = math.floor(ppos.y) + y,
            z = math.floor(ppos.z) + z,
          }

          local node = core.get_node_or_nil(pos)

          if node then
            if node.name == "jc_memorial_blocks:2025" then
              if vector.distance(pos, ppos) <= 1.2 then
                found_2025 = true
              end
            elseif node.name == "jc_memorial_blocks:2026" then
              if vector.distance(pos, ppos) <= 1.2 then
                found_2026 = true
              end
            end
          end

        end
      end
    end

    -- 2025 healing sound
    if found_2025 then
      if not healing_sounds[name] then
        healing_sounds[name] = core.sound_play("healing", {
          to_player = name,
          gain = 0.1,
          loop = true,
        })
      end
    elseif healing_sounds[name] then
      core.sound_stop(healing_sounds[name])
      healing_sounds[name] = nil
    end

    -- 2026 satiation sound
    if found_2026 then
      if not satiation_sounds[name] then
        satiation_sounds[name] = core.sound_play("satiation", {
          to_player = name,
          gain = 0.1,
          loop = true,
        })
      end
    elseif satiation_sounds[name] then
      core.sound_stop(satiation_sounds[name])
      satiation_sounds[name] = nil
    end

    ::continue::
  end
end)

---------------------------------------
-- 2027 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2027", {
  description = S("2027 Memorial Block"),
  short_description = S("2027 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2027_top.png",
    "jc_memorial_blocks_2027_bottom.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    core.get_meta(pos):set_string("infotext", S("2027 Memorial Block"))
  end,
  on_punch = function(pos)
    core.get_meta(pos):set_string("infotext", S("2027 Memorial Block"))
  end,
})

---------------------------------------
-- 2027 Memorial: Name Hiding
---------------------------------------

local memorial_2027_players = {}
local memorial_2027_timer = 0
local HIDDEN_TEXTURE = "heart.png^[colorize:#aa66ff:200"

local function is_near_2027_memorial(player)
  local ppos = player:get_pos()
  local base = vector.round(ppos)

  for x = -1, 1 do
    for y = -1, 1 do
      for z = -1, 1 do
        local pos = vector.add(base, {x = x, y = y, z = z})
        local node = core.get_node_or_nil(pos)
        if node and node.name == "jc_memorial_blocks:2027"
            and vector.distance(pos, ppos) <= 1.7 then
          return true
        end
      end
    end
  end

  return false
end

-- Particles follow the player and are sent only to that player,
-- so they don't give away a hidden player's position.
local function hidden_particles(player, amount, time, speed)
  return core.add_particlespawner({
    amount = amount,
    time = time,
    attached = player,
    playername = player:get_player_name(),
    minpos = {x = -0.8, y = 0, z = -0.8},
    maxpos = {x = 0.8, y = 1.8, z = 0.8},
    minvel = {x = -speed, y = 0.1, z = -speed},
    maxvel = {x = speed, y = 0.5, z = speed},
    minexptime = 1,
    maxexptime = 2,
    minsize = 1,
    maxsize = 2.5,
    texture = HIDDEN_TEXTURE,
    glow = 12,
  })
end

local function hide_name(player, state)
  -- Alpha 0 removes the nametag. Empty text would still show the name.
  player:set_nametag_attributes({
    color = {a = 0, r = 255, g = 255, b = 255},
    bgcolor = {a = 0, r = 0, g = 0, b = 0},
  })
  state.active = true

  hidden_particles(player, 60, 0.5, 1.5)              -- one-time burst
  state.spawner = hidden_particles(player, 3, 0, 0.1) -- lasting aura

  player:set_properties({is_visible = false })

  core.chat_send_player(player:get_player_name(), S("Your name is now hidden until you leave the server."))
end

local function update_2027(player)
  local name = player:get_player_name()
  local state = memorial_2027_players[name]

  if state and state.active then
    return -- stays hidden until the player disconnects
  end

  if not is_near_2027_memorial(player) then
    if state then
      memorial_2027_players[name] = nil
      core.chat_send_player(name, S("Memorial countdown cancelled."))
    end
    return
  end

  if not state then
    memorial_2027_players[name] = {remaining = 5}
    core.chat_send_player(name,
      S("Your name will be hidden in 5 seconds. Step away to cancel."))
    return
  end

  state.remaining = state.remaining - 1
  if state.remaining > 0 then
    core.chat_send_player(name,
      S("Your name will be hidden in @1 seconds.", tostring(state.remaining)))
  else
    hide_name(player, state)
  end
end

core.register_globalstep(function(dtime)
  memorial_2027_timer = memorial_2027_timer + dtime
  if memorial_2027_timer < 1 then
    return
  end
  memorial_2027_timer = 0

  for _, player in ipairs(core.get_connected_players()) do
    update_2027(player)
  end
end)

core.register_on_leaveplayer(function(player)
  local name = player:get_player_name()

  if healing_sounds[name] then
    core.sound_stop(healing_sounds[name])
    healing_sounds[name] = nil
  end

  if satiation_sounds[name] then
    core.sound_stop(satiation_sounds[name])
    satiation_sounds[name] = nil
  end

  local state = memorial_2027_players[name]
  if state and state.spawner then
    core.delete_particlespawner(state.spawner)
  end
  memorial_2027_players[name] = nil
end)

core.register_chatcommand("memorial_sounds", {
  params = "<on|off>",
  description = S("Enable or disable memorial block sounds."),
  func = function(name, param)
    local player = core.get_player_by_name(name)
    if not player then
      return false, S("Player not found.")
    end

    local meta = player:get_meta()
    param = param:lower()

    if param == "off" then
      meta:set_string("memorial_sounds", "off")

      if healing_sounds[name] then
        core.sound_stop(healing_sounds[name])
        healing_sounds[name] = nil
      end

      if satiation_sounds[name] then
        core.sound_stop(satiation_sounds[name])
        satiation_sounds[name] = nil
      end

      core.log("action", "[MEMORIAL BLOCK SOUNDS] " .. name .. " turned _OFF_ sounds")
      return true, S("Memorial block sounds disabled.")
    elseif param == "on" then
      meta:set_string("memorial_sounds", "on")
      core.log("action", "[MEMORIAL BLOCK SOUNDS] " .. name .. " turned ON sounds")
      return true, S("Memorial block sounds enabled.")
    end

    return false, S("Usage: /memorial_sounds <on|off>")
  end,
})

    if meta:get_string("memorial_sounds") == "off" then
      if healing_sounds[name] then
        core.sound_stop(healing_sounds[name])
        healing_sounds[name] = nil
      end

      if satiation_sounds[name] then
        core.sound_stop(satiation_sounds[name])
        satiation_sounds[name] = nil
      end

      goto continue
    end

    -- Search the same area that the block effects use
    for x = -1, 1 do
      for y = -1, 1 do
        for z = -1, 1 do
          local pos = {
            x = math.floor(ppos.x) + x,
            y = math.floor(ppos.y) + y,
            z = math.floor(ppos.z) + z,
          }

          local node = core.get_node_or_nil(pos)

          if node then
            if node.name == "jc_memorial_blocks:2025" then
              if vector.distance(pos, ppos) <= 1.2 then
                found_2025 = true
              end
            elseif node.name == "jc_memorial_blocks:2026" then
              if vector.distance(pos, ppos) <= 1.2 then
                found_2026 = true
              end
            end
          end

        end
      end
    end

    -- 2025 healing sound
    if found_2025 then
      if not healing_sounds[name] then
        healing_sounds[name] = core.sound_play("healing", {
          to_player = name,
          gain = 0.1,
          loop = true,
        })
      end
    elseif healing_sounds[name] then
      core.sound_stop(healing_sounds[name])
      healing_sounds[name] = nil
    end

    -- 2026 satiation sound
    if found_2026 then
      if not satiation_sounds[name] then
        satiation_sounds[name] = core.sound_play("satiation", {
          to_player = name,
          gain = 0.1,
          loop = true,
        })
      end
    elseif satiation_sounds[name] then
      core.sound_stop(satiation_sounds[name])
      satiation_sounds[name] = nil
    end

    ::continue::
  end
end)

---------------------------------------
-- 2027 Memorial Block
---------------------------------------
core.register_node("jc_memorial_blocks:2027", {
  description = S("2027 Memorial Block"),
  short_description = S("2027 Memorial Block"),
  tiles = {
    "jc_memorial_blocks_2027_top.png",
    "jc_memorial_blocks_2027_bottom.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
    "jc_memorial_blocks_2027_side.png",
  },
  is_ground_content = false,
  groups = {cracky = 2, not_in_creative_inventory = 1},
  light_source = 10,
  sounds = default.node_sound_stone_defaults(),

  on_construct = function(pos)
    core.get_meta(pos):set_string("infotext", S("2027 Memorial Block"))
  end,
  on_punch = function(pos)
    core.get_meta(pos):set_string("infotext", S("2027 Memorial Block"))
  end,
})

---------------------------------------
-- 2027 Memorial: Name Hiding
---------------------------------------

local memorial_2027_players = {}
local memorial_2027_timer = 0
local HIDDEN_TEXTURE = "heart.png^[colorize:#aa66ff:200"

local function is_near_2027_memorial(player)
  local ppos = player:get_pos()
  local base = vector.round(ppos)

  for x = -1, 1 do
    for y = -1, 1 do
      for z = -1, 1 do
        local pos = vector.add(base, {x = x, y = y, z = z})
        local node = core.get_node_or_nil(pos)
        if node and node.name == "jc_memorial_blocks:2027"
            and vector.distance(pos, ppos) <= 1.7 then
          return true
        end
      end
    end
  end

  return false
end

-- Particles follow the player and are sent only to that player,
-- so they don't give away a hidden player's position.
local function hidden_particles(player, amount, time, speed)
  return core.add_particlespawner({
    amount = amount,
    time = time,
    attached = player,
    playername = player:get_player_name(),
    minpos = {x = -0.8, y = 0, z = -0.8},
    maxpos = {x = 0.8, y = 1.8, z = 0.8},
    minvel = {x = -speed, y = 0.1, z = -speed},
    maxvel = {x = speed, y = 0.5, z = speed},
    minexptime = 1,
    maxexptime = 2,
    minsize = 1,
    maxsize = 2.5,
    texture = HIDDEN_TEXTURE,
    glow = 12,
  })
end

local function hide_name(player, state)
  -- Alpha 0 removes the nametag. Empty text would still show the name.
  player:set_nametag_attributes({
    color = {a = 0, r = 255, g = 255, b = 255},
    bgcolor = {a = 0, r = 0, g = 0, b = 0},
  })
  state.active = true

  hidden_particles(player, 60, 0.5, 1.5)              -- one-time burst
  state.spawner = hidden_particles(player, 3, 0, 0.1) -- lasting aura

  player:set_properties({is_visible = false })

  core.chat_send_player(player:get_player_name(), S("Your name is now hidden until you leave the server."))
end

local function update_2027(player)
  local name = player:get_player_name()
  local state = memorial_2027_players[name]

  if state and state.active then
    return -- stays hidden until the player disconnects
  end

  if not is_near_2027_memorial(player) then
    if state then
      memorial_2027_players[name] = nil
      core.chat_send_player(name, S("Memorial countdown cancelled."))
    end
    return
  end

  if not state then
    memorial_2027_players[name] = {remaining = 5}
    core.chat_send_player(name,
      S("Your name will be hidden in 5 seconds. Step away to cancel."))
    return
  end

  state.remaining = state.remaining - 1
  if state.remaining > 0 then
    core.chat_send_player(name,
      S("Your name will be hidden in @1 seconds.", tostring(state.remaining)))
  else
    hide_name(player, state)
  end
end

core.register_globalstep(function(dtime)
  memorial_2027_timer = memorial_2027_timer + dtime
  if memorial_2027_timer < 1 then
    return
  end
  memorial_2027_timer = 0

  for _, player in ipairs(core.get_connected_players()) do
    update_2027(player)
  end
end)

core.register_on_leaveplayer(function(player)
  local name = player:get_player_name()

  if healing_sounds[name] then
    core.sound_stop(healing_sounds[name])
    healing_sounds[name] = nil
  end

  if satiation_sounds[name] then
    core.sound_stop(satiation_sounds[name])
    satiation_sounds[name] = nil
  end

  local state = memorial_2027_players[name]
  if state and state.spawner then
    core.delete_particlespawner(state.spawner)
  end
  memorial_2027_players[name] = nil
end)

core.register_chatcommand("memorial_sounds", {
  params = "<on|off>",
  description = S("Enable or disable memorial block sounds."),
  func = function(name, param)
    local player = core.get_player_by_name(name)
    if not player then
      return false, S("Player not found.")
    end

    local meta = player:get_meta()
    param = param:lower()

    if param == "off" then
      meta:set_string("memorial_sounds", "off")

      if healing_sounds[name] then
        core.sound_stop(healing_sounds[name])
        healing_sounds[name] = nil
      end

      if satiation_sounds[name] then
        core.sound_stop(satiation_sounds[name])
        satiation_sounds[name] = nil
      end

      core.log("action", "[MEMORIAL BLOCK SOUNDS] " .. name .. " turned _OFF_ sounds")
      return true, S("Memorial block sounds disabled.")
    elseif param == "on" then
      meta:set_string("memorial_sounds", "on")
      core.log("action", "[MEMORIAL BLOCK SOUNDS] " .. name .. " turned ON sounds")
      return true, S("Memorial block sounds enabled.")
    end

    return false, S("Usage: /memorial_sounds <on|off>")
  end,
})