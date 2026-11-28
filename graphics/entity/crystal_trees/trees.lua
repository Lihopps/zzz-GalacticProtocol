
local dir = "__zzz-GalacticProtocol__/graphics/entity/crystal_trees/"

local function anim(files, w, h, shift, scale)
  local stripes = {}
  for _, f in ipairs(files) do
    stripes[#stripes + 1] = { filename = dir .. f, width_in_frames = 1, height_in_frames = 1 }
  end
  return { width = w, height = h, frame_count = #files, stripes = stripes, shift = shift, scale = scale }
end

local particles = {
  type = "create-particle", repeat_count = 15, particle_name = "wooden-particle",
  initial_height = 2.0, initial_height_deviation = 2.0,
  offset_deviation = { { -0.5, -0.5 }, { 0.5, 0.5 } },
  speed_from_center = 0.01, speed_from_center_deviation = 0.03,
}

return {
  { -- crystal_01 (spire, violet)
    trunk  = anim({ "crystal_01_trunk.png", "crystal_01_trunk.png" }, 194, 286, { 0.6819, -1.3497 }, 0.5),
    leaves = anim({ "crystal_01_leaves.png" }, 194, 286, { 0.6819, -1.3497 }, 0.5),
    shadow = anim({ "crystal_01_shadow.png", "crystal_01_shadow_trunk.png" }, 194, 286, { 0.6819, -1.3497 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_02 (cluster, violet)
    trunk  = anim({ "crystal_02_trunk.png", "crystal_02_trunk.png" }, 156, 202, { 0.1103, -0.9656 }, 0.5),
    leaves = anim({ "crystal_02_leaves.png" }, 156, 202, { 0.1103, -0.9656 }, 0.5),
    shadow = anim({ "crystal_02_shadow.png", "crystal_02_shadow_trunk.png" }, 156, 202, { 0.1103, -0.9656 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_03 (cluster, cyan)
    trunk  = anim({ "crystal_03_trunk.png", "crystal_03_trunk.png" }, 126, 212, { 0.4467, -0.4787 }, 0.5),
    leaves = anim({ "crystal_03_leaves.png" }, 126, 212, { 0.4467, -0.4787 }, 0.5),
    shadow = anim({ "crystal_03_shadow.png", "crystal_03_shadow_trunk.png" }, 126, 212, { 0.4467, -0.4787 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_04 (spire, ice)
    trunk  = anim({ "crystal_04_trunk.png", "crystal_04_trunk.png" }, 232, 346, { 0.6491, -1.3735 }, 0.5),
    leaves = anim({ "crystal_04_leaves.png" }, 232, 346, { 0.6491, -1.3735 }, 0.5),
    shadow = anim({ "crystal_04_shadow.png", "crystal_04_shadow_trunk.png" }, 232, 346, { 0.6491, -1.3735 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_05 (cluster, ice)
    trunk  = anim({ "crystal_05_trunk.png", "crystal_05_trunk.png" }, 130, 186, { 0.3186, -0.276 }, 0.5),
    leaves = anim({ "crystal_05_leaves.png" }, 130, 186, { 0.3186, -0.276 }, 0.5),
    shadow = anim({ "crystal_05_shadow.png", "crystal_05_shadow_trunk.png" }, 130, 186, { 0.3186, -0.276 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_06 (cluster, magenta)
    trunk  = anim({ "crystal_06_trunk.png", "crystal_06_trunk.png" }, 192, 270, { 0.5597, -0.9773 }, 0.5),
    leaves = anim({ "crystal_06_leaves.png" }, 192, 270, { 0.5597, -0.9773 }, 0.5),
    shadow = anim({ "crystal_06_shadow.png", "crystal_06_shadow_trunk.png" }, 192, 270, { 0.5597, -0.9773 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_07 (cluster, amber)
    trunk  = anim({ "crystal_07_trunk.png", "crystal_07_trunk.png" }, 138, 234, { 0.296, -0.4619 }, 0.5),
    leaves = anim({ "crystal_07_leaves.png" }, 138, 234, { 0.296, -0.4619 }, 0.5),
    shadow = anim({ "crystal_07_shadow.png", "crystal_07_shadow_trunk.png" }, 138, 234, { 0.296, -0.4619 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
  { -- crystal_08 (candelabra, cyan)
    trunk  = anim({ "crystal_08_trunk.png", "crystal_08_trunk.png" }, 170, 264, { 0.5369, -1.0204 }, 0.5),
    leaves = anim({ "crystal_08_leaves.png" }, 170, 264, { 0.5369, -1.0204 }, 0.5),
    shadow = anim({ "crystal_08_shadow.png", "crystal_08_shadow_trunk.png" }, 170, 264, { 0.5369, -1.0204 }, 0.5),
    leaf_generation = particles,
    branch_generation = particles,
  },
}
