local script_data =
{
    finished = {},
    victory_research = "gp-dyson-building",
    no_victory = false
}

local INFO1 =
  {
    image_path ="__zzz-GalacticProtocol__/graphics/victory-dyson.png",
    title = {"gui-game-finished.victory"},
    message ={"star.victory-message-space-age"},
    bullet_points =
    {
      {"victory-bullet-point-1"},
      {"victory-bullet-point-2"},
      {"victory-bullet-point-3"},
      {"victory-bullet-point-4"}
    },
    final_message = {"star.victory-final-message"},
  }
 

local on_research_finished = function(event)
    if script_data.no_victory then return end

    if not script_data.victory_research then return end

    if event.research.name ~= script_data.victory_research then return end
    local force = event.research.force
    if script_data.finished[force.name] then return end
    script_data.finished[force.name] = true

    game.set_win_ending_info(INFO1)
    game.reset_game_state()
    game.enable_galaxy_of_fame_button = true
    game.set_game_state
    {
        game_finished = true,
        player_won = true,
        can_continue = true,
        victorious_force = force
    }
end


local gp_finish_script = {}

gp_finish_script.events =
{
    [defines.events.on_research_finished] = on_research_finished
}

gp_finish_script.on_configuration_changed = function()
    storage.gp_finish_script = storage.gp_finish_script or script_data
end

gp_finish_script.on_init = function()
    storage.gp_finish_script = storage.gp_finish_script or script_data
end

gp_finish_script.on_load = function()
    script_data = storage.gp_finish_script or script_data
end

return gp_finish_script
